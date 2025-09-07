import QtQuick
import org.kde.plasma.plasmoid
import org.kde.plasma.private.mpris as Mpris

Item {

    property var mpris2Model: Mpris.Mpris2Model { }
    property var indexPlayer: mpris2Model.currentPlayer
    readonly property string trackName: mpris2Model.currentPlayer?.track
    readonly property string albumName: mpris2Model.currentPlayer?.album
    readonly property string artistName: mpris2Model.currentPlayer?.artist
    readonly property int playbackStatus: mpris2Model.currentPlayer?.playbackStatus ?? 0
    readonly property bool isPlaying: playbackStatus === Mpris.PlaybackStatus.Playing

    property bool coverByNetwork: Plasmoid.configuration.coverByNetwork
    property bool coverMprisIsImage: false
    property url coverMpris: mpris2Model.currentPlayer?.artUrl
    property url cover: coverMprisIsImage ? coverMpris : coverByNetwork ? onlineCover : coverMpris

    property url onlineCover

    Image {
        id: cov
        source: coverMpris
        visible: false
        sourceSize.width: 16
        sourceSize.height: 16
        retainWhileLoading: false
        onStatusChanged: {
            if (cov.status === Image.Ready) {
                coverMprisIsImage = true
            }
        }
    }

    function nextTrack() {
        mpris2Model.currentPlayer.Next();
    }
    function playPause() {
        mpris2Model.currentPlayer.PlayPause();
    }
    function prevTrack() {
        mpris2Model.currentPlayer.Previous();
    }

    onCoverByNetworkChanged: {
        if (coverByNetwork) {
            getCover.start()
        }
    }
    onTrackNameChanged: {
        onlineCover = ""
        coverMprisIsImage = coverByNetwork ? false : true
        getCover.start()
    }

    Component.onCompleted: {
        if (coverByNetwork) { getCoverArt(artistName, albumName) }
    }

    Timer {
        id: getCover
        interval: 100
        running: false
        repeat: false
        onTriggered: if (coverByNetwork) { getCoverArt(artistName, albumName) }
    }

    // Función que consulta la API de iTunes Search para obtener la portada del álbum.
    // Si no se obtiene resultado, elimina texto entre corchetes en artist y album y vuelve a intentar.
    function getCoverArt(artist, album) {
        var term = (artist + " " + album);
        var itunesUrl = "https://itunes.apple.com/search?term=" + term + "&entity=album&limit=1";
        console.log("Consultando iTunes en:", itunesUrl);

        var xhr = new XMLHttpRequest();
        xhr.onreadystatechange = function() {
            if (xhr.readyState === XMLHttpRequest.DONE) {
                if (xhr.status === 200) {
                    var response = JSON.parse(xhr.responseText);
                    if (response.resultCount > 0 && response.results.length > 0) {
                        var albumData = response.results[0];
                        // Se utiliza artworkUrl100 y se modifica para obtener una imagen de mayor resolución.
                        var coverUrl = albumData.artworkUrl100;
                        coverUrl = coverUrl.replace(/100x100bb.jpg$/, "600x600bb.jpg");
                        console.log("Cover URL encontrado:", coverUrl);
                        onlineCover = coverUrl;
                    } else {
                        // No se encontró resultado, se elimina texto entre corchetes de artist y album.
                        var newArtist = artist.replace(/\[[^\]]*\]/g, "").trim();
                        var newAlbum = album.replace(/\[[^\]]*\]/g, "").trim();
                        if (newArtist !== artist || newAlbum !== album) {
                            console.log("No se encontró resultado. Reintentando con valores modificados:", newArtist, newAlbum);
                            getCoverArt(newArtist, newAlbum);
                        } else {
                            console.log("No se encontró resultado incluso tras eliminar texto entre []");
                        }
                    }
                } else {
                    console.log("Error en la consulta: " + xhr.status);
                }
            }
        };
        xhr.open("GET", itunesUrl);
        xhr.send();
    }
}


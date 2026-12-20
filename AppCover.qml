import QtQml
import OpenWave.Cover 1.0

ApplicationCover {
    id: cover

    required property var app
    property string viewed: ""
    readonly property var photos: app.library.photos
    readonly property var photo: photos.find(entry => entry.path === viewed) || photos[0] || null

    function remember() {
        if (app.viewerPath.length)
            viewed = app.viewerPath
    }

    window: app
    style: photo ? ApplicationCover.Picture : ApplicationCover.Tinted
    picture: photo ? photo.url : ""
    headline: photo ? photo.dateLabel || "" : ""
    Component.onCompleted: remember()

    Connections {
        target: cover.app
        function onViewerPathChanged() { cover.remember() }
    }
}

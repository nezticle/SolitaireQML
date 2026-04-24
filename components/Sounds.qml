import QtQuick
import QtMultimedia

// Sound effect collection. Set soundEnabled = false to silence everything.
Item {
    id: root

    property bool soundEnabled: true

    function playCardFlip()  { if (soundEnabled && flipSound.status  === SoundEffect.Ready) flipSound.play()  }
    function playCardPlace() { if (soundEnabled && placeSound.status === SoundEffect.Ready) placeSound.play() }
    function playCardDeal()  { if (soundEnabled && dealSound.status  === SoundEffect.Ready) dealSound.play()  }
    function playWin()       { if (soundEnabled && winSound.status   === SoundEffect.Ready) winSound.play()   }

    SoundEffect { id: flipSound;  source: Qt.resolvedUrl("../sounds/card_flip.wav")    }
    SoundEffect { id: placeSound; source: Qt.resolvedUrl("../sounds/card_place.wav")   }
    SoundEffect { id: dealSound;  source: Qt.resolvedUrl("../sounds/card_deal.wav")    }
    SoundEffect { id: winSound;   source: Qt.resolvedUrl("../sounds/win_fanfare.wav")  }
}

import QtQuick
import QtQuick.Controls
import QtQuick.Controls.Material
import QtQuick.Layouts

ApplicationWindow {
    id: window
    visible: true
    width: 412
    height: 900
    title: "ТВ Бабушка"
    color: "#15151D"

    Material.theme: Material.Dark
    Material.accent: "#B69CFF"
    Material.primary: "#B69CFF"

    property int currentLesson: -1
    property string searchQuery: ""
    property int currentStep: 0
    property var activeSteps: currentLesson >= 0 ? lessons.get(currentLesson).steps.split("\n\n") : []
    property string stepText: activeSteps.length > 0 ? activeSteps[Math.min(currentStep, activeSteps.length - 1)] : ""

    ListModel {
        id: lessons
        ListElement {
            title: "Включить телевизор"
            subtitle: "Найдём кнопку питания"
            symbol: "⏻"
            color: "#373044"
            ink: "#E2D4FF"
            steps: "Возьмите пульт в руку.\n\nНайдите кнопку с символом ⏻. Обычно она находится в верхней части пульта.\n\nНажмите её один раз и подождите несколько секунд."
        }
        ListElement {
            title: "Изменить громкость"
            subtitle: "Сделаем звук громче или тише"
            symbol: "♫"
            color: "#28374D"
            ink: "#D0E2FF"
            steps: "Найдите на пульте кнопки VOL + и VOL −.\n\nНажимайте VOL +, чтобы сделать звук громче.\n\nНажимайте VOL −, чтобы сделать звук тише."
        }
        ListElement {
            title: "Переключить канал"
            subtitle: "Перейдём на другую передачу"
            symbol: "▣"
            color: "#432B37"
            ink: "#FFD0DC"
            steps: "Найдите кнопки PROG + и PROG −.\n\nНажмите PROG +, чтобы перейти на следующий канал.\n\nНажмите PROG −, чтобы вернуться назад."
        }
        ListElement {
            title: "Научиться управлять меню"
            subtitle: "Стрелки, кнопка OK и возврат назад"
            symbol: "✥"
            color: "#263B39"
            ink: "#C8F0E7"
            steps: "Шаг 1. Нажмите HOME (домик), чтобы открыть главное меню телевизора.\n\nШаг 2. Нажимайте стрелки вверх, вниз, вправо и влево, чтобы передвигаться по пунктам на экране.\n\nШаг 3. Когда нужный пункт выделен, нажмите OK в центре стрелок.\n\nШаг 4. Если открыли не то, нажмите BACK (назад) один раз.\n\nПодсказка: нажимайте кнопки спокойно, по одному разу, и ждите реакции телевизора."
        }
        ListElement {
            title: "Открыть YouTube"
            subtitle: "Посмотрим видео"
            symbol: "▶"
            color: "#473525"
            ink: "#FFE0BF"
            steps: "Шаг 1. Нажмите кнопку HOME (домик) на пульте.\n\nШаг 2. На экране телевизора откроется главное меню. Найдите раздел Приложения (Apps).\n\nШаг 3. Стрелками на пульте выберите YouTube. Нажмите OK.\n\nШаг 4. Подождите, пока YouTube загрузится. Чтобы выбрать видео, используйте стрелки и кнопку OK.\n\nВажно: не нажимайте отдельную кнопку YouTube на пульте — если она не работает, открывайте приложение через HOME. Названия пунктов меню могут немного отличаться."
        }
        ListElement {
            title: "Открыть Netflix"
            subtitle: "Найдём приложение через меню телевизора"
            symbol: "N"
            color: "#432B37"
            ink: "#FFD0DC"
            steps: "Шаг 1. Нажмите кнопку HOME (домик) на пульте.\n\nШаг 2. Найдите раздел Приложения (Apps).\n\nШаг 3. Стрелками выберите Netflix и нажмите OK.\n\nШаг 4. Дождитесь загрузки. Если телевизор попросит войти в аккаунт, остановитесь и попросите близкого помочь.\n\nЕсли Netflix не отображается в списке, возможно, приложение недоступно для этой модели телевизора или его нужно установить."
        }
        ListElement {
            title: "Пульт не реагирует"
            subtitle: "Проверим самые простые причины"
            symbol: "?"
            color: "#263B39"
            ink: "#C8F0E7"
            steps: "Шаг 1. Подойдите так, чтобы между пультом и телевизором ничего не закрывало путь.\n\nШаг 2. Направьте верхнюю часть пульта на телевизор и нажмите нужную кнопку один раз.\n\nШаг 3. Если реакции нет, попросите близкого проверить батарейки и правильно ли они установлены.\n\nШаг 4. Если пульт всё равно не работает, не разбирайте его самостоятельно — попросите близкого помочь."
        }
        ListElement {
            title: "Выключить звук"
            subtitle: "Временно выключим и включим звук"
            symbol: "♫"
            color: "#473525"
            ink: "#FFE0BF"
            steps: "Шаг 1. Найдите на пульте кнопку MUTING или кнопку со значком перечёркнутого динамика.\n\nШаг 2. Нажмите её один раз. Звук должен исчезнуть.\n\nШаг 3. Чтобы вернуть звук, нажмите эту же кнопку ещё раз.\n\nЕсли такой кнопки нет, используйте VOL −, чтобы сделать звук тише, и VOL +, чтобы снова сделать громче."
        }
        ListElement {
            title: "Выбрать HDMI"
            subtitle: "Переключим телевизор на приставку или другое устройство"
            symbol: "▣"
            color: "#28374D"
            ink: "#D0E2FF"
            steps: "Шаг 1. Найдите кнопку INPUT или SOURCE на пульте. Иногда на ней нарисован прямоугольник со стрелкой.\n\nШаг 2. Нажмите её один раз. На экране появится список источников сигнала.\n\nШаг 3. Стрелками выберите нужный вход, например HDMI 1 или HDMI 2.\n\nШаг 4. Нажмите OK и подождите несколько секунд.\n\nЕсли кнопки INPUT или SOURCE нет, не нажимайте случайные кнопки — попросите близкого показать, где в меню находится выбор входа."
        }
        ListElement {
            title: "Вернуться к телевизору"
            subtitle: "Закроем приложение и найдём каналы"
            symbol: "⌂"
            color: "#293D34"
            ink: "#D0F0D9"
            steps: "Шаг 1. Нажмите BACK (назад) несколько раз, пока не выйдете из открытого видео или приложения.\n\nШаг 2. Если появилось главное меню, найдите раздел ТВ или Live TV стрелками.\n\nШаг 3. Выберите ТВ и нажмите OK.\n\nЕсли такого пункта нет, нажмите кнопку TV на пульте, если она есть. Названия меню могут отличаться в зависимости от модели телевизора."
        }
        ListElement {
            title: "Открыть ivi"
            subtitle: "Найдём фильмы и сериалы"
            symbol: "ivi"
            color: "#432B37"
            ink: "#FFD0DC"
            steps: "Шаг 1. Нажмите HOME (домик) на пульте. Не используйте отдельную кнопку ivi, если она не работает.\n\nШаг 2. Найдите на экране раздел Приложения (Apps).\n\nШаг 3. Стрелками выберите приложение ivi и нажмите OK. Подождите, пока оно откроется.\n\nШаг 4. Выберите фильм или мультфильм стрелками и нажмите OK.\n\nЕсли ivi нет в списке, возможно, приложение не установлено или недоступно на этой модели телевизора. Попросите близкого помочь с установкой."
        }
        ListElement {
            title: "Пауза и продолжение видео"
            subtitle: "Остановим фильм и включим снова"
            symbol: "Ⅱ"
            color: "#28374D"
            ink: "#D0E2FF"
            steps: "Шаг 1. Когда фильм идёт, нажмите OK или центральную кнопку пульта один раз. На экране могут появиться кнопки управления.\n\nШаг 2. Выберите значок паузы (Ⅱ) стрелками и нажмите OK. На некоторых приложениях пауза срабатывает сразу от кнопки OK.\n\nШаг 3. Чтобы продолжить просмотр, выберите значок ▶ и нажмите OK.\n\nПодсказка: если не получилось, нажмите BACK один раз и попробуйте снова."
        }
        ListElement {
            title: "Найти фильм или мультфильм"
            subtitle: "Выберем то, что хочется посмотреть"
            symbol: "⌕"
            color: "#263B39"
            ink: "#C8F0E7"
            steps: "Шаг 1. Откройте нужное приложение, например YouTube или ivi.\n\nШаг 2. Найдите значок лупы или слово Поиск. Перемещайтесь стрелками и нажмите OK.\n\nШаг 3. Если на экране появилась клавиатура, выбирайте буквы стрелками и нажимайте OK.\n\nШаг 4. Выберите подходящий результат и нажмите OK.\n\nЕсли вводить название неудобно, можно выбрать фильм из разделов на главной странице приложения."
        }
        ListElement {
            title: "Если видео не загружается"
            subtitle: "Проверим подключение к интернету"
            symbol: "⌁"
            color: "#473525"
            ink: "#FFE0BF"
            steps: "Шаг 1. Подождите немного: иногда видео загружается не сразу.\n\nШаг 2. Нажмите BACK один раз и попробуйте открыть видео ещё раз.\n\nШаг 3. Если появляется сообщение об отсутствии сети, телевизор может быть отключён от Wi-Fi.\n\nШаг 4. Попросите близкого проверить подключение телевизора к домашнему Wi-Fi. Не меняйте настройки сети самостоятельно, если не уверены."
        }
        ListElement {
            title: "Правильно выйти из приложения"
            subtitle: "Вернёмся на главный экран телевизора"
            symbol: "⌂"
            color: "#293D34"
            ink: "#D0F0D9"
            steps: "Шаг 1. Нажмите BACK (назад) один или несколько раз, чтобы закрыть меню или выйти из просмотра.\n\nШаг 2. Если хотите вернуться на главный экран, нажмите HOME (домик).\n\nШаг 3. На главном экране можно выбрать другое приложение или раздел ТВ.\n\nНе отключайте телевизор из розетки для выхода из приложения."
        }
        ListElement {
            title: "Настроить таймер сна"
            subtitle: "Чтобы телевизор выключился сам"
            symbol: "◷"
            color: "#373044"
            ink: "#E2D4FF"
            steps: "Шаг 1. Нажмите HOME и найдите Настройки (Settings).\n\nШаг 2. Найдите раздел Таймеры (Timers) или Таймер сна (Sleep Timer). Название зависит от модели.\n\nШаг 3. Выберите время, через которое телевизор должен выключиться, и нажмите OK.\n\nШаг 4. Чтобы отменить таймер, вернитесь в этот раздел и выберите Выкл. Если не нашли нужный пункт, попросите близкого помочь."
        }
        ListElement {
            title: "Включить субтитры"
            subtitle: "Если хочется читать слова из фильма"
            symbol: "CC"
            color: "#28374D"
            ink: "#D0E2FF"
            steps: "Шаг 1. Во время просмотра нажмите OK, чтобы показать панель управления видео.\n\nШаг 2. Найдите значок CC, Субтитры или значок диалога. Иногда этот пункт находится в настройках самого приложения.\n\nШаг 3. Выберите нужный язык стрелками и нажмите OK.\n\nШаг 4. Чтобы убрать субтитры, откройте этот пункт снова и выберите Выкл. Не во всех фильмах доступны субтитры."
        }
        ListElement {
            title: "Изменить режим изображения"
            subtitle: "Выберем комфортную картинку"
            symbol: "☼"
            color: "#473525"
            ink: "#FFE0BF"
            steps: "Шаг 1. Нажмите HOME и откройте Настройки (Settings).\n\nШаг 2. Найдите Изображение (Picture) или Экран.\n\nШаг 3. Если доступны режимы Стандартный, Кино или Яркий, выберите тот, который нравится.\n\nШаг 4. Если не уверены, оставьте прежние настройки. Названия пунктов отличаются у разных моделей Sony."
        }
        ListElement {
            title: "Проверить подключение к Wi-Fi"
            subtitle: "Если приложения не открываются"
            symbol: "⌁"
            color: "#263B39"
            ink: "#C8F0E7"
            steps: "Шаг 1. Если YouTube или ivi не загружается, телевизор мог потерять подключение к интернету.\n\nШаг 2. Нажмите HOME и откройте Настройки (Settings).\n\nШаг 3. Найдите Сеть (Network) или Интернет и посмотрите, подключён ли телевизор к Wi-Fi.\n\nШаг 4. Если сеть отключена или телевизор просит пароль, попросите близкого помочь. Не меняйте пароль самостоятельно."
        }
        ListElement {
            title: "Перемотать фильм"
            subtitle: "Пауза, продолжение и поиск нужного места"
            symbol: "▶"
            color: "#432B37"
            ink: "#FFD0DC"
            steps: "Шаг 1. Во время просмотра нажмите OK, чтобы открыть панель управления.\n\nШаг 2. Выберите Пауза (Ⅱ), чтобы остановить видео, или Воспроизведение (▶), чтобы продолжить.\n\nШаг 3. Для перемотки используйте значки перемотки или полосу времени, если они есть на экране.\n\nШаг 4. В разных приложениях управление может отличаться. Если запутались, нажмите BACK один раз."
        }
        ListElement {
            title: "Нет звука"
            subtitle: "Проверим громкость и отключение звука"
            symbol: "♫"
            color: "#473525"
            ink: "#FFE0BF"
            steps: "Шаг 1. Нажмите VOL + несколько раз, чтобы проверить громкость.\n\nШаг 2. Проверьте, не включено ли отключение звука кнопкой MUTING. Нажмите её один раз, если звук выключен.\n\nШаг 3. Если подключена приставка или колонки, убедитесь, что они включены.\n\nШаг 4. Если звука всё равно нет, не меняйте сложные настройки — попросите близкого помочь."
        }
        ListElement {
            title: "Нет изображения"
            subtitle: "Если экран чёрный или написано Нет сигнала"
            symbol: "▣"
            color: "#28374D"
            ink: "#D0E2FF"
            steps: "Шаг 1. Убедитесь, что телевизор включён. Нажмите POWER один раз и подождите.\n\nШаг 2. Если написано Нет сигнала, возможно, выбран неправильный вход. Нажмите INPUT или SOURCE.\n\nШаг 3. Если пользуетесь приставкой, попросите близкого проверить, включена ли она и подключён ли кабель.\n\nШаг 4. Не вытаскивайте кабели из розетки самостоятельно. Если экран остаётся чёрным, обратитесь за помощью."
        }
        ListElement {
            title: "Переключиться между приложениями"
            subtitle: "Например, с ivi на YouTube"
            symbol: "▦"
            color: "#263B39"
            ink: "#C8F0E7"
            steps: "Шаг 1. Нажмите HOME (домик), чтобы открыть главное меню телевизора.\n\nШаг 2. Найдите раздел Приложения (Apps).\n\nШаг 3. Стрелками выберите другое приложение, например ivi или YouTube, и нажмите OK.\n\nШаг 4. Подождите, пока новое приложение откроется. Если старое видео продолжает звучать, сначала нажмите BACK, чтобы выйти из него."
        }
        ListElement {
            title: "Вернуться к обычным телеканалам"
            subtitle: "Выйдем из приложений и вернёмся к ТВ"
            symbol: "⌂"
            color: "#293D34"
            ink: "#D0F0D9"
            steps: "Шаг 1. Нажмите HOME (домик).\n\nШаг 2. Найдите раздел ТВ, Live TV или Каналы. Название зависит от модели телевизора.\n\nШаг 3. Выберите этот раздел стрелками и нажмите OK.\n\nЕсли такого пункта нет, нажмите кнопку TV на пульте, если она есть. Если не получается, попросите близкого показать нужный пункт."
        }
        ListElement {
            title: "Что означают кнопки пульта"
            subtitle: "Разберём основные обозначения"
            symbol: "⌘"
            color: "#373044"
            ink: "#E2D4FF"
            steps: "Важно: у разных пультов Sony кнопки могут выглядеть и располагаться по-разному. Ищите надпись или похожий значок — не обязательно точное место.\n\nPOWER или ⏻ — включает и выключает телевизор.\n\nHOME или значок домика — открывает главное меню телевизора.\n\nСтрелки и OK — помогают выбрать пункт на экране и открыть его.\n\nBACK или RETURN — возвращает на предыдущий экран.\n\nVOL + и VOL − — делают звук громче или тише.\n\nCH или PROG + и − — переключают телеканалы.\n\nINPUT или SOURCE — выбирает подключённое устройство, например HDMI.\n\nMUTING или перечёркнутый динамик — временно выключает звук.\n\nЕсли какой-то кнопки на вашем пульте нет, просто пропустите её. Не нажимайте незнакомые кнопки наугад."
        }
    }

    function lessonMatches(title, subtitle) {
        var q = searchQuery.trim()
        if (q.length === 0)
            return true
        q = q.toLocaleLowerCase()
        return title.toLocaleLowerCase().indexOf(q) !== -1
                || subtitle.toLocaleLowerCase().indexOf(q) !== -1
    }

    function hasSearchResults() {
        for (var i = 0; i < lessons.count; ++i) {
            var item = lessons.get(i)
            if (lessonMatches(item.title, item.subtitle))
                return true
        }
        return false
    }

    function openLesson(index) {
        currentLesson = index
        currentStep = 0
    }

    function moveStep(direction) {
        var next = currentStep + direction
        if (next >= 0 && next < activeSteps.length) {
            currentStep = next
            stepCard.opacity = 0.35
            stepCard.scale = 0.975
            stepAnimation.restart()
        }
    }

    header: ToolBar {
        height: 64
        background: Rectangle { color: "#15151D" }
        RowLayout {
            anchors.fill: parent
            anchors.leftMargin: 22
            anchors.rightMargin: 22
            Label {
                text: "ТВ помощник"
                font.pixelSize: 21
                font.weight: Font.DemiBold
                color: "#F4F0FA"
                Layout.fillWidth: true
            }
            Label {
                text: "SONY"
                font.pixelSize: 13
                font.weight: Font.Bold
                color: "#B69CFF"
            }
        }
    }

    ScrollView {
        anchors.fill: parent
        clip: true
        contentWidth: availableWidth

        ColumnLayout {
            width: parent.width
            spacing: 18

            Item { Layout.preferredHeight: 2 }

            Rectangle {
                Layout.fillWidth: true
                Layout.leftMargin: 18
                Layout.rightMargin: 18
                Layout.preferredHeight: currentLesson < 0 ? 190 : 0
                visible: currentLesson < 0
                radius: 30
                gradient: Gradient {
                    GradientStop { position: 0.0; color: "#30283E" }
                    GradientStop { position: 0.55; color: "#292435" }
                    GradientStop { position: 1.0; color: "#222B3A" }
                }
                clip: true

                Rectangle {
                    width: 138; height: 138; radius: 69
                    x: parent.width - 92; y: -42
                    color: "#22232D"; opacity: 0.20
                    SequentialAnimation on scale {
                        loops: Animation.Infinite
                        NumberAnimation { to: 1.12; duration: 2200; easing.type: Easing.InOutSine }
                        NumberAnimation { to: 1.0; duration: 2200; easing.type: Easing.InOutSine }
                    }
                }
                Rectangle {
                    width: 74; height: 74; radius: 37
                    x: parent.width - 142; y: 112
                    color: "#B69CFF"; opacity: 0.22
                    SequentialAnimation on rotation {
                        loops: Animation.Infinite
                        NumberAnimation { to: 360; duration: 14000; easing.type: Easing.Linear }
                    }
                }

                Repeater {
                    model: 12
                    delegate: Rectangle {
                        width: 5 + (index % 3) * 2
                        height: width
                        radius: width / 2
                        color: index % 2 === 0 ? "#FFFFFF" : "#B69CE8"
                        x: 12 + (index * 29) % Math.max(1, parent.width - 24)
                        y: 28 + (index * 17) % Math.max(1, parent.height - 48)
                        opacity: 0.12
                        SequentialAnimation on opacity {
                            loops: Animation.Infinite
                            NumberAnimation { to: 0.75; duration: 900 + index * 75 }
                            NumberAnimation { to: 0.12; duration: 1100 + index * 55 }
                        }
                        SequentialAnimation on y {
                            loops: Animation.Infinite
                            NumberAnimation { to: y - 16; duration: 1800 + index * 90 }
                            NumberAnimation { to: y; duration: 1800 + index * 90 }
                        }
                    }
                }

                ColumnLayout {
                    anchors.fill: parent
                    anchors.margins: 22
                    spacing: 8

                    Label {
                        text: "Здравствуйте! ♥"
                        color: "#F5F0FF"
                        font.pixelSize: 29
                        font.weight: Font.Bold
                    }
                    Label {
                        text: "Освоим телевизор спокойно,\nпо одному простому шагу."
                        color: "#D1C8E0"
                        font.pixelSize: 18
                        wrapMode: Text.WordWrap
                        Layout.fillWidth: true
                    }
                    Label {
                        text: "Не спешите. Всё обязательно получится."
                        color: "#B69CFF"
                        font.pixelSize: 14
                        font.weight: Font.Medium
                    }
                }
            }

            ColumnLayout {
                visible: currentLesson < 0
                Layout.fillWidth: true
                Layout.leftMargin: 20
                Layout.rightMargin: 20
                spacing: 10

                Label {
                    text: "Выберите, чему хотите научиться"
                    color: "#F4F0FA"
                    font.pixelSize: 21
                    font.weight: Font.Bold
                    Layout.bottomMargin: 2
                }

                RowLayout {
                    Layout.fillWidth: true
                    spacing: 8

                    TextField {
                        id: lessonSearch
                        Layout.fillWidth: true
                        Layout.preferredHeight: 56
                        placeholderText: "Найти урок… например, звук"
                        placeholderTextColor: "#91899E"
                        color: "#F4F0FA"
                        font.pixelSize: 16
                        leftPadding: 18
                        rightPadding: 14
                        onTextChanged: searchQuery = text
                        background: Rectangle {
                            radius: 19
                            color: "#22232D"
                            border.color: lessonSearch.activeFocus ? "#A88BFF" : "#393744"
                            border.width: lessonSearch.activeFocus ? 2 : 1
                            Behavior on border.color { ColorAnimation { duration: 160 } }
                        }
                    }

                    Button {
                        Layout.preferredWidth: 54
                        Layout.preferredHeight: 54
                        text: "×"
                        font.pixelSize: 25
                        visible: searchQuery.length > 0
                        onClicked: {
                            lessonSearch.clear()
                            lessonSearch.focus = false
                        }
                        background: Rectangle { radius: 18; color: "#373044" }
                        contentItem: Label {
                            text: parent.text
                            color: "#E8DFFF"
                            font: parent.font
                            horizontalAlignment: Text.AlignHCenter
                            verticalAlignment: Text.AlignVCenter
                        }
                    }
                }

                Label {
                    visible: searchQuery.length > 0 && !hasSearchResults()
                    Layout.fillWidth: true
                    text: "Ничего не найдено. Попробуйте другое слово."
                    color: "#D2CDDA"
                    font.pixelSize: 15
                    wrapMode: Text.WordWrap
                    padding: 18
                    background: Rectangle { radius: 18; color: "#22232D" }
                }

                RowLayout {
                    Layout.fillWidth: true
                    Layout.topMargin: 3
                    Layout.bottomMargin: 2
                    Label {
                        text: searchQuery.length > 0 ? "РЕЗУЛЬТАТЫ ПОИСКА" : "ВСЕ УРОКИ"
                        color: "#D2CDDA"
                        font.pixelSize: 12
                        font.weight: Font.Bold
                        font.letterSpacing: 1.2
                        Layout.fillWidth: true
                    }
                    Label {
                        text: {
                            var n = 0
                            for (var i = 0; i < lessons.count; ++i) {
                                var lesson = lessons.get(i)
                                if (lessonMatches(lesson.title, lesson.subtitle))
                                    n++
                            }
                            return n + (n === 1 ? " урок" : n < 5 ? " урока" : " уроков")
                        }
                        color: "#C9B5FF"
                        font.pixelSize: 13
                        font.weight: Font.DemiBold
                    }
                }

                Repeater {
                    model: lessons
                    delegate: ItemDelegate {
                        visible: lessonMatches(model.title, model.subtitle)
                        property real introScale: 0.92
                        opacity: introScale
                        scale: pressed ? 0.975 : introScale
                        Component.onCompleted: entrance.start()
                        ParallelAnimation {
                            id: entrance
                            NumberAnimation { target: parent; property: "opacity"; from: 0; to: 1; duration: 360; easing.type: Easing.OutCubic }
                            NumberAnimation { target: parent; property: "introScale"; from: 0.92; to: 1; duration: 420; easing.type: Easing.OutBack }
                        }
                        Behavior on scale { NumberAnimation { duration: 150; easing.type: Easing.OutCubic } }
                        Layout.fillWidth: true
                        Layout.preferredHeight: 88
                        padding: 0
                        onClicked: openLesson(index)

                        background: Rectangle {
                            radius: 18
                            color: "#252632"
                            border.color: parent.pressed ? "#B69CFF" : "#41404F"
                            border.width: parent.pressed ? 2 : 1
                            Behavior on border.color { ColorAnimation { duration: 140 } }
                        }

                        contentItem: RowLayout {
                            spacing: 14
                            Rectangle {
                                Layout.preferredWidth: 58
                                Layout.preferredHeight: 58
                                radius: index % 4 === 0 ? 29 : index % 4 === 1 ? 11 : index % 4 === 2 ? 21 : 5
                                color: model.color
                                Label {
                                    anchors.centerIn: parent
                                    text: model.symbol
                                    color: model.ink
                                    font.pixelSize: 28
                                    font.weight: Font.Bold
                                }
                            }
                            ColumnLayout {
                                Layout.fillWidth: true
                                spacing: 4
                                Label {
                                    text: model.title
                                    color: "#F4F0FA"
                                    font.pixelSize: 17
                                    font.weight: Font.DemiBold
                                    wrapMode: Text.WordWrap
                                    Layout.fillWidth: true
                                }
                                Label {
                                    text: model.subtitle
                                    color: "#B5ADBF"
                                    font.pixelSize: 13
                                    wrapMode: Text.WordWrap
                                    Layout.fillWidth: true
                                }
                            }
                            Label {
                                text: "›"
                                color: "#B69CFF"
                                font.pixelSize: 30
                                Layout.rightMargin: 12
                            }
                        }
                    }
                }

                Rectangle {
                    Layout.fillWidth: true
                    Layout.preferredHeight: 104
                    radius: 26
                    color: "#B69CFF"
                    Layout.topMargin: 4

                    RowLayout {
                        anchors.fill: parent
                        anchors.margins: 18
                        spacing: 14
                        Label {
                            text: "?"
                            color: "#F4F0FA"
                            font.pixelSize: 34
                            font.weight: Font.Bold
                        }
                        ColumnLayout {
                            Layout.fillWidth: true
                            spacing: 3
                            Label {
                                text: "Нужна помощь?"
                                color: "#F4F0FA"
                                font.pixelSize: 18
                                font.weight: Font.Bold
                            }
                            Label {
                                text: "Здесь можно спокойно повторить урок."
                                color: "#E4D9F7"
                                font.pixelSize: 13
                                wrapMode: Text.WordWrap
                                Layout.fillWidth: true
                            }
                        }
                    }
                }
            }

            ColumnLayout {
                visible: currentLesson >= 0
                Layout.fillWidth: true
                Layout.leftMargin: 20
                Layout.rightMargin: 20
                spacing: 16

                Button {
                    text: "←  Назад к урокам"
                    flat: true
                    onClicked: currentLesson = -1
                    contentItem: Label {
                        text: parent.text
                        color: "#B69CFF"
                        font.pixelSize: 16
                        font.weight: Font.DemiBold
                        verticalAlignment: Text.AlignVCenter
                    }
                    background: Rectangle { color: "transparent" }
                }

                Label {
                    text: currentLesson >= 0 ? lessons.get(currentLesson).title : ""
                    color: "#F4F0FA"
                    font.pixelSize: 27
                    font.weight: Font.Bold
                    wrapMode: Text.WordWrap
                    Layout.fillWidth: true
                }

                Rectangle {
                    Layout.fillWidth: true
                    Layout.preferredHeight: 112
                    radius: 18
                    color: currentLesson >= 0 ? lessons.get(currentLesson).color : "#E8DEF8"
                    Label {
                        anchors.centerIn: parent
                        text: currentLesson >= 0 ? lessons.get(currentLesson).symbol : ""
                        color: currentLesson >= 0 ? lessons.get(currentLesson).ink : "#E2D4FF"
                        font.pixelSize: 54
                        font.weight: Font.Bold
                    }
                }

                ColumnLayout {
                    Layout.fillWidth: true
                    spacing: 12

                    RowLayout {
                        Layout.fillWidth: true
                        Label {
                            text: "ШАГ " + (currentStep + 1) + " ИЗ " + activeSteps.length
                            color: "#B69CFF"
                            font.pixelSize: 13
                            font.weight: Font.Bold
                            Layout.fillWidth: true
                        }
                        Label {
                            text: Math.round((currentStep + 1) / Math.max(1, activeSteps.length) * 100) + "%"
                            color: "#B5ADBF"
                            font.pixelSize: 13
                            font.weight: Font.DemiBold
                        }
                    }

                    Rectangle {
                        Layout.fillWidth: true
                        Layout.preferredHeight: 9
                        radius: 5
                        color: "#343440"
                        clip: true
                        Rectangle {
                            width: parent.width * (currentStep + 1) / Math.max(1, activeSteps.length)
                            height: parent.height
                            radius: 5
                            color: "#A88BFF"
                            Behavior on width { NumberAnimation { duration: 300; easing.type: Easing.OutCubic } }
                        }
                    }
                }

                Rectangle {
                    id: stepCard
                    Layout.fillWidth: true
                    Layout.minimumHeight: 270
                    implicitHeight: Math.max(270, stepContent.implicitHeight + 48)
                    radius: 30
                    color: currentStep < activeSteps.length && stepText.startsWith("Важно:")
                           ? "#FFF0C2" : "#292A36"
                    border.color: currentStep < activeSteps.length && stepText.startsWith("Важно:")
                                 ? "#D5A94F" : "#555365"
                    border.width: 1
                    scale: 1
                    opacity: 1
                    Behavior on scale { NumberAnimation { duration: 260; easing.type: Easing.OutBack } }
                    Behavior on opacity { NumberAnimation { duration: 180; easing.type: Easing.OutCubic } }

                    SequentialAnimation {
                        id: stepAnimation
                        NumberAnimation { target: stepCard; property: "opacity"; to: 1; duration: 220; easing.type: Easing.OutCubic }
                        NumberAnimation { target: stepCard; property: "scale"; to: 1; duration: 260; easing.type: Easing.OutBack }
                    }

                    ColumnLayout {
                        id: stepContent
                        anchors.fill: parent
                        anchors.margins: 24
                        spacing: 18

                        Rectangle {
                            Layout.preferredWidth: 62
                            Layout.preferredHeight: 62
                            radius: 22
                            color: stepText.startsWith("Важно:") ? "#F2C96D" : "#6650A4"
                            Label {
                                anchors.centerIn: parent
                                text: stepText.startsWith("Важно:") ? "!" : String(currentStep + 1)
                                color: stepText.startsWith("Важно:") ? "#34250A" : "#FFFFFF"
                                font.pixelSize: 27
                                font.weight: Font.Bold
                            }
                        }

                        Label {
                            Layout.fillWidth: true
                            text: stepText
                            color: stepText.startsWith("Важно:") ? "#382A12" : "#FFFFFF"
                            font.pixelSize: 20
                            lineHeight: 1.35
                            wrapMode: Text.WordWrap
                        }

                        Label {
                            Layout.fillWidth: true
                            text: currentStep === activeSteps.length - 1
                                  ? "Это последний шаг. Вы почти у цели!"
                                  : "Не торопитесь. Когда выполните этот шаг, нажмите «Далее»."
                            color: stepText.startsWith("Важно:") ? "#66532D" : "#D0CBD8"
                            font.pixelSize: 14
                            wrapMode: Text.WordWrap
                        }
                    }
                }

                RowLayout {
                    Layout.fillWidth: true
                    spacing: 10

                    Button {
                        Layout.preferredWidth: 112
                        Layout.preferredHeight: 60
                        enabled: currentStep > 0
                        text: "Назад"
                        font.pixelSize: 16
                        onClicked: moveStep(-1)
                        background: Rectangle {
                            radius: 20
                            color: parent.enabled ? "#EEE9F6" : "#F4F2F6"
                        }
                        contentItem: Label {
                            text: parent.text
                            color: parent.enabled ? "#51445F" : "#B8B2C0"
                            font: parent.font
                            horizontalAlignment: Text.AlignHCenter
                            verticalAlignment: Text.AlignVCenter
                        }
                    }

                    Button {
                        Layout.fillWidth: true
                        Layout.preferredHeight: 60
                        text: currentStep === activeSteps.length - 1 ? "Завершить ♥" : "Далее  →"
                        font.pixelSize: 18
                        font.weight: Font.Bold
                        onClicked: {
                            if (currentStep < activeSteps.length - 1)
                                moveStep(1)
                            else
                                doneDialog.open()
                        }
                        background: Rectangle {
                            radius: 20
                            color: "#B69CFF"
                        }
                        contentItem: Label {
                            text: parent.text
                            color: "#FFFFFF"
                            font: parent.font
                            horizontalAlignment: Text.AlignHCenter
                            verticalAlignment: Text.AlignVCenter
                        }
                    }
                }

                Button {
                    Layout.fillWidth: true
                    Layout.preferredHeight: 54
                    text: "Начать урок заново"
                    font.pixelSize: 16
                    onClicked: {
                        currentStep = 0
                        stepCard.opacity = 0.35
                        stepCard.scale = 0.975
                        stepAnimation.restart()
                    }
                    background: Rectangle {
                        radius: 20
                        color: "#292633"
                    }
                    contentItem: Label {
                        text: parent.text
                        color: "#D1C8E0"
                        font: parent.font
                        horizontalAlignment: Text.AlignHCenter
                        verticalAlignment: Text.AlignVCenter
                    }
                }
            }

            Item { Layout.preferredHeight: 24 }
        }
    }

    Dialog {
        id: doneDialog
        anchors.centerIn: parent
        width: Math.min(window.width - 40, 340)
        modal: true
        title: "Отлично! ♥"
        background: Rectangle { color: "#24232E"; radius: 24; border.color: "#454052" }
        standardButtons: Dialog.Ok
        Label {
            width: parent.width
            text: "Вы молодец! Если получилось не сразу — ничего страшного. Можно попробовать ещё раз."
            wrapMode: Text.WordWrap
            font.pixelSize: 17
            color: "#EEEAF4"
        }
    }
}

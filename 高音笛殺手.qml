import QtQuick 2.0
import MuseScore 3.0

MuseScore {
    menuPath: "Plugins.直笛手指編號(強制直式)"
    description: "強制關閉自動排版，確保指法垂直對齊 (巴洛克式)"
    version: "3.0"

    onRun: {
        if (!curScore) {
            console.log("沒有打開的樂譜");
            Qt.quit();
            return;
        }

        curScore.startCmd();

        // 參數設定
        var myTextSize =6;
        var initialYOffset =4.0; // 距離音符下方的初始距離
        var lineSpacing = 3;    // 每個數字之間的行距

        // 巴洛克式指法陣列
        var recorderMap = {
            60: ["0","1","2","3","4","5","6","7"],
            61: ["0","1","2","3","4","5","6","7半"],
            62: ["0","1","2","3","4","5","6"],
            63: ["0","1","2","3","4","5","6半"],
            64: ["0","1","2","3","4","5"],
            65: ["0","1","2","3","4","","6","7"],    // Fa
            66: ["0","1","2","3","","5","6"],
            67: ["0","1","2","3"],
            68: ["0","1","2","","4","5半"],
            69: ["0","1","2"],
            70: ["0","1","","3","4"],
            71: ["0","1"],
            
            72: ["0","","2"],                         // 高音 Do
            73: ["","1","2"],
            74: ["","","2"],
            75: ["Ø","1","2","3","4","5","6"],
            76: ["Ø","1","2","3","4","5"],
            77: ["Ø","1","2","3","4","","6"],         // 高音 Fa
            78: ["Ø","1","2","3","","5"],
            79: ["Ø","1","2","3"],
            80: ["Ø","1","2","","4"],
            81: ["Ø","1","2"],
            82: ["Ø","1","","3","4","","6"],
            83: ["Ø","1","2","","4","5"],
            
            84: ["Ø","1","","","4","5"]               // 超高音 Do
        };

        for (var staffIdx = 0; staffIdx < curScore.nstaves; staffIdx++) {
            var cursor = curScore.newCursor();
            cursor.staffIdx = staffIdx;
            cursor.rewind(0);

            while (cursor.segment) {
                var element = cursor.element;

                if (element && element.type === Element.CHORD) {
                    var notes = element.notes;
                    
                    if (notes.length > 0) {
                        var topNote = notes[0]; 
                        var fingeringArray = recorderMap[topNote.pitch];

                        if (fingeringArray) {
                            for (var i = 0; i < fingeringArray.length; i++) {
                                var fingerNumber = fingeringArray[i];
                                
                                if (fingerNumber !== "") {
                                    var text = newElement(Element.STAFF_TEXT);
                                    text.text = fingerNumber;
                                    text.placement = Placement.BELOW;
                                    text.textSize = myTextSize;
                                    text.align = Align.HCenter; // 水平置中
                                    
                                    // 【核心破解 1】強制關閉自動防碰撞
                                    text.autoplace = false; 
                                    
                                    // 【核心破解 2】使用 Qt.point 賦予絕對偏移座標
                                    var finalY = initialYOffset + (i * lineSpacing);
                                    text.offset = Qt.point(0, finalY);
                                    
                                    cursor.add(text);
                                }
                            }
                        }
                    }
                }
                cursor.next(); 
            }
        }

        curScore.endCmd();
        Qt.quit();
    }
}
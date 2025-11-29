.model small
.data

    msg01 db "##### Welcome to the electronic store #####",0dh,0ah,0dh,0ah,"$"
    msg02 db "Please enter the number of department",0dh,0ah,0dh,0ah,"$"
    msg03 db "1: Phones department",0dh,0ah,"$"
    msg04 db "2: Tablets department",0dh,0ah,"$"
    msg05 db "3: Laptops department",0dh,0ah,"$"

    msg06 db 0dh,0ah,"##### Phones department #####",0dh,0ah,0dh,0ah,"$"
    msg07 db "1: Samsung",0dh,0ah,"$"
    msg08 db "2: Iphone",0dh,0ah,"$"
    msg09 db "3: Xiaomi",0dh,0ah,"$"
    msg10 db "4: Infinix",0dh,0ah,"$"
    msg11 db "5: Honor",0dh,0ah,"$"
    msg12 db "6: Realme",0dh,0ah,"$"

    msg13 db 0dh,0ah,"##### Tablets department #####",0dh,0ah,0dh,0ah,"$"
    msg14 db "1: Samsung",0dh,0ah,"$"
    msg15 db "2: Ipad",0dh,0ah,"$"
    msg16 db "3: Huawei",0dh,0ah,"$"
    msg17 db "4: Lenovo",0dh,0ah,"$"

    msg18 db 0dh,0ah,"##### Laptops department #####",0dh,0ah,0dh,0ah,"$"
    msg19 db "1: Dell",0dh,0ah,"$"
    msg20 db "2: Macbook",0dh,0ah,"$"
    msg21 db "3: Hp",0dh,0ah,"$"
    msg22 db "4: Asus",0dh,0ah,"$"
    msg23 db "5: Acer",0dh,0ah,"$"
    msg24 db "6: Msi",0dh,0ah,"$"

    msg25 db "The price is: ","$"
    
    nl db 0dh,0ah,"$"
    
    error db 0dh,0ah,"Please enter another number",0dh,0ah,"$"
    
    p100 db "100","$"
    p200 db "200","$"
    p300 db "300","$"
    p400 db "400","$"
    p500 db "500","$"
    p600 db "600","$"
    p700 db "700","$"
    p800 db "800","$"
    p900 db "900","$"
    p1000 db "1000","$"
    p1200 db "1200","$"
    p1500 db "1500","$"
    p1600 db "1600","$"
    p1700 db "1700","$"
    p1800 db "1800","$"
    p1900 db "1900","$"
    p2000 db "2000","$"
    
.code
    MAIN PROC FAR
        .STARTUP
            call departments
        choice:    
            call input
            cmp al,31h
            je lphones
            cmp al,32h
            je ltablets
            cmp al,33h
            je llaptops
            call again
            jmp choice
        phonechoice:
            call input
            LEA DX, nl
            call output
            cmp al,31h
            je lphoneSamsung
            cmp al,32h
            je lphoneIphone
            cmp al,33h
            je lphoneXiaomi
            cmp al,34h
            je lphoneInfinix
            cmp al,35h
            je lphoneHonor
            cmp al,36h
            je lphoneRealme
            call again
            jmp phonechoice
        tabletchoice:
            call input
            LEA DX, nl
            call output
            cmp al,31h
            je ltabletSamsung
            cmp al,32h
            je ltabletIpad
            cmp al,33h
            je ltabletHuawei
            cmp al,34h
            je ltabletLenovo
            call again
            jmp tabletchoice
        laptopchoice:
            call input
            LEA DX, nl
            call output
            cmp al,31h
            je llaptopDell
            cmp al,32h
            je llaptopMacbook
            cmp al,33h
            je llaptopHp
            cmp al,34h
            je llaptopAsus
            cmp al,35h
            je llaptopAcer
            cmp al,36h
            je llaptopMsi
            call again
            jmp laptopchoice
        lphones:
            call phones
        ltablets:
            call tablets
        llaptops:
            call laptops
        lphoneSamsung:
            call phoneSamsung
        lphoneIphone:
            call phoneIphone
        lphoneXiaomi:
            call phoneXiaomi
        lphoneInfinix:
            call phoneInfinix
        lphoneHonor:
            call phoneHonor
        lphoneRealme:
            call phoneRealme
        ltabletSamsung:
            call tabletSamsung
        ltabletIpad:
            call tabletIpad
        ltabletHuawei:
            call tabletHuawei
        ltabletLenovo:
            call tabletLenovo
        llaptopDell:
            call laptopDell
        llaptopMacbook:
            call laptopMacbook
        llaptopHp:
            call laptopHp
        llaptopAsus:
            call laptopAsus
        llaptopAcer:
            call laptopAcer
        llaptopMsi:
            call laptopMsi
        exit:
        .EXIT
    MAIN ENDP
        departments proc near
        
            LEA DX, msg01
            MOV AH,09
            INT 21H
            
            LEA DX, msg02
            MOV AH,09
            INT 21H
            
            LEA DX, msg03
            MOV AH,09
            INT 21H
            
            LEA DX, msg04
            MOV AH,09
            INT 21H
            
            LEA DX, msg05
            MOV AH,09
            INT 21H
            
            ret
        departments endp
        
        phones proc near
        
            LEA DX, msg06
            MOV AH,09
            INT 21H
            
            LEA DX, msg07
            MOV AH,09
            INT 21H
                    
            LEA DX, msg08
            MOV AH,09
            INT 21H
                    
            LEA DX, msg09
            MOV AH,09
            INT 21H
                    
            LEA DX, msg10
            MOV AH,09
            INT 21H
                    
            LEA DX, msg11
            MOV AH,09
            INT 21H
                    
            LEA DX, msg12
            MOV AH,09
            INT 21H
            
            jmp phonechoice
            
        phones endp
            
        tablets proc near
            LEA DX, msg13
            MOV AH,09
            INT 21H
            
            LEA DX, msg14
            MOV AH,09
            INT 21H
                    
            LEA DX, msg15
            MOV AH,09
            INT 21H
                    
            LEA DX, msg16
            MOV AH,09
            INT 21H
                    
            LEA DX, msg17
            MOV AH,09
            INT 21H
            
            jmp tabletchoice
        
        tablets endp
            
        laptops proc near
            LEA DX, msg18
            MOV AH,09
            INT 21H
            
            LEA DX, msg19
            MOV AH,09
            INT 21H
                    
            LEA DX, msg20
            MOV AH,09
            INT 21H
                    
            LEA DX, msg21
            MOV AH,09
            INT 21H
                    
            LEA DX, msg22
            MOV AH,09
            INT 21H
                    
            LEA DX, msg23
            MOV AH,09
            INT 21H
                    
            LEA DX, msg24
            MOV AH,09
            INT 21H
            
            jmp laptopchoice
        laptops endp
        
        phoneSamsung proc near
            LEA DX, msg07
            MOV AH,09
            INT 21H
            
            LEA DX, msg25
            MOV AH,09
            INT 21H
            
            LEA DX, p1000
            MOV AH,09
            INT 21H
            jmp exit
        
        phoneSamsung endp
        
        phoneIphone proc near
            LEA DX, msg08
            MOV AH,09
            INT 21H
            
            LEA DX, msg25
            MOV AH,09
            INT 21H
            
            LEA DX, p1200
            MOV AH,09
            INT 21H
            jmp exit
        
        phoneIphone endp
        
        phoneXiaomi proc near
            LEA DX, msg09
            MOV AH,09
            INT 21H
            
            LEA DX, msg25
            MOV AH,09
            INT 21H
            
            LEA DX, p800
            MOV AH,09
            INT 21H
            jmp exit
        
        phoneXiaomi endp
        
        phoneInfinix proc near
            LEA DX, msg10
            MOV AH,09
            INT 21H
            
            LEA DX, msg25
            MOV AH,09
            INT 21H
            
            LEA DX, p500
            MOV AH,09
            INT 21H
            jmp exit
        
        phoneInfinix endp
        
        phoneHonor proc near
            LEA DX, msg11
            MOV AH,09
            INT 21H
            
            LEA DX, msg25
            MOV AH,09
            INT 21H
            
            LEA DX, p900
            MOV AH,09
            INT 21H
            jmp exit
        
        phoneHonor endp
        
        phoneRealme proc near
            LEA DX, msg12
            MOV AH,09
            INT 21H
            
            LEA DX, msg25
            MOV AH,09
            INT 21H
            
            LEA DX, p700
            MOV AH,09
            INT 21H
            jmp exit
        
        phoneRealme endp
        
        tabletSamsung proc near
            LEA DX, msg14
            MOV AH,09
            INT 21H
            
            LEA DX, msg25
            MOV AH,09
            INT 21H
            
            LEA DX, p800
            MOV AH,09
            INT 21H
            jmp exit
        
        tabletSamsung endp
        
        tabletIpad proc near
            LEA DX, msg15
            MOV AH,09
            INT 21H
            
            LEA DX, msg25
            MOV AH,09
            INT 21H
            
            LEA DX, p900
            MOV AH,09
            INT 21H
            jmp exit
        
        tabletIpad endp
        
        tabletHuawei proc near
            LEA DX, msg16
            MOV AH,09
            INT 21H
            
            LEA DX, msg25
            MOV AH,09
            INT 21H
            
            LEA DX, p700
            MOV AH,09
            INT 21H
            jmp exit
        
        tabletHuawei endp
        
        tabletLenovo proc near
            LEA DX, msg17
            MOV AH,09
            INT 21H
            
            LEA DX, msg25
            MOV AH,09
            INT 21H
            
            LEA DX, p600
            MOV AH,09
            INT 21H
            jmp exit
        
        tabletLenovo endp
            
        laptopDell proc near
            LEA DX, msg19
            MOV AH,09
            INT 21H
            
            LEA DX, msg25
            MOV AH,09
            INT 21H
            
            LEA DX, p1900
            MOV AH,09
            INT 21H
            jmp exit
        
        laptopDell endp
          
        laptopMacbook proc near
            LEA DX, msg20
            MOV AH,09
            INT 21H
            
            LEA DX, msg25
            MOV AH,09
            INT 21H
            
            LEA DX, p2000
            MOV AH,09
            INT 21H
            jmp exit
        
        laptopMacbook endp
          
        laptopHp proc near
            LEA DX, msg21
            MOV AH,09
            INT 21H
            
            LEA DX, msg25
            MOV AH,09
            INT 21H
            
            LEA DX, p1800
            MOV AH,09
            INT 21H
            jmp exit
        
        laptopHp endp
          
        laptopAsus proc near
            LEA DX, msg22
            MOV AH,09
            INT 21H
            
            LEA DX, msg25
            MOV AH,09
            INT 21H
            
            LEA DX, p1500
            MOV AH,09
            INT 21H
            jmp exit
        
        laptopAsus endp
        
        laptopAcer proc near
            LEA DX, msg23
            MOV AH,09
            INT 21H
            
            LEA DX, msg25
            MOV AH,09
            INT 21H
            
            LEA DX, p1700
            MOV AH,09
            INT 21H
            jmp exit
        
        laptopAcer endp
        
        laptopMsi proc near
            LEA DX, msg24
            MOV AH,09
            INT 21H
            
            LEA DX, msg25
            MOV AH,09
            INT 21H
            
            LEA DX, p1600
            MOV AH,09
            INT 21H
            jmp exit
        
        laptopMsi endp
        
        input proc near
            MOV AH,1
            INT 21H
            
            ret
        input endp
        
        output proc near
            MOV AH,09
            INT 21H
            
            ret
        output endp
        
        again proc near
            LEA DX, error
            MOV AH,09
            INT 21H
            
            ret
        again endp
        
end MAIN
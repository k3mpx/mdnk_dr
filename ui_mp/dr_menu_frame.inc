#ifndef DR_MENU_ALIGN
	#define DR_MENU_ALIGN 0 0 /*HORIZONTAL_ALIGN_FULLSCREEN VERTICAL_ALIGN_FULLSCREEN*/
#endif	

		// background
		itemDef 
		{
			name 			"dr_menu_background"
			rect			48 45 580 420 DR_MENU_ALIGN
			style			WINDOW_STYLE_SHADER
			background  	"dr_menu"
    		forecolor   	0.22 1.45 0.58 0.7
			visible			1
			decoration
		}


		// header
		itemDef 
		{
			rect			80 30 480 60
			style			WINDOW_STYLE_SHADER
			background		"uidr_header"
			visible			0
			decoration
		}

		// nickname
		/*itemDef
		{
			visible			0 // when( menuisopen( "team_select" ) )
			origin			90 80
			forecolor		1 1 1 1
			exp				text( dvarString( "name" ) )
			textfont		UI_FONT_NORMAL
			textalign		ITEM_ALIGN_LEFT
			textscale		0.8
			decoration
		}*/

		itemDef
		{
			visible			0 //when( !menuisopen( "team_select" ) )
			origin			510 68
			forecolor		1 1 1 1
			exp				text( dvarString( "name" ) )
			textfont		UI_FONT_NORMAL
			textalign		ITEM_ALIGN_RIGHT
			textscale		0.4
			decoration
		}

		// menu name
		itemDef
		{
			visible			1 //when( !menuisopen( "team_select" ) )
			origin			75 85
			forecolor		0.22 1.45 0.58 1
			exp				text( dvarString( "menuName" ) )
			textfont		UI_FONT_NORMAL
			textalign		ITEM_ALIGN_LEFT
			textscale		0.5
			decoration
		}
		itemDef
		{
			visible			when( menuisopen( "team_select" ) )
			origin			125 85
			forecolor		1 1 1 1
			exp 			text( "Deathrun" )
			textfont		UI_FONT_NORMAL
			textalign		ITEM_ALIGN_LEFT
			textscale		0.5
			decoration
		}

		// rank icon
		itemDef 
		{
			rect			/*528 44*/ 518 37 32 32
			style			WINDOW_STYLE_SHADER
			exp				material( tablelookup( "mp/rankIconTable.csv", 0, stat(252), stat(2326)+1 ) )
			//background		"uidr_header"
			visible			0
			decoration
		}

		// rank name
		itemDef
		{
			visible			0
			origin			550 82
			forecolor		0.95 0.95 0.95 1
			exp				text( "@"+tablelookup("mp/ranktable.csv",0,stat(252)+1,5) )
			textfont		UI_FONT_NORMAL
			textalign		ITEM_ALIGN_RIGHT
			textscale		0.32
			decoration
		}

		itemDef
		{
			style		WINDOW_STYLE_FILLED 
			forecolor	1 1 1 0.8 
			rect		540 435 10 10

			type		ITEM_TYPE_BUTTON
			exp			text( " " ) 
			textfont	UI_FONT_NORMAL
			textstyle	ITEM_TEXTSTYLE_SHADOWED 
			textalign	ITEM_ALIGN_LEFT
			textscale	0.32
			textalignx	70
			textaligny	22
			visible		when( !dvarInt( "dr_ee1" ) )
			action 
			{ 
				play "ee1"; 
				execNow "set dr_ee1 1";
			} 
		} 

//+"  -"+"U "+"M"+"A"+"D"+"?"


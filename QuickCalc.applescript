use AppleScript version "2.4"
use framework "Foundation"
use framework "AppKit"
use framework "WebKit"
use scripting additions

property win : missing value

on run
	set vaultPath to (POSIX path of (path to application support folder from user domain)) & "QuickCalcVault/"
	set mediaPath to vaultPath & "media/"
	set htmlPath to vaultPath & "index.html"
	set manifestJsPath to vaultPath & "manifest.js"
	set bundledHtml to POSIX path of (path to resource "index.html")
	
	do shell script "mkdir -p " & quoted form of mediaPath & " && cp -f " & quoted form of bundledHtml & " " & quoted form of htmlPath & " && [ -f " & quoted form of manifestJsPath & " ] || printf 'window.VAULT_ITEMS = [];
' > " & quoted form of manifestJsPath
	
	set rect to current application's NSMakeRect(0, 0, 320, 470)
	set styleMask to (current application's NSWindowStyleMaskTitled as integer) + ¬
		(current application's NSWindowStyleMaskClosable as integer) + ¬
		(current application's NSWindowStyleMaskMiniaturizable as integer) + ¬
		(current application's NSWindowStyleMaskResizable as integer)
	
	set win to current application's NSWindow's alloc()'s initWithContentRect:rect styleMask:styleMask backing:(current application's NSBackingStoreBuffered) defer:false
	win's setTitle:"QuickCalc"
	win's setBackgroundColor:(current application's NSColor's colorWithCalibratedRed:0.11 green:0.11 blue:0.12 alpha:1.0)
	win's setDelegate:me
	win's |center|()
	
	set config to current application's WKWebViewConfiguration's new()
	set webView to current application's WKWebView's alloc()'s initWithFrame:rect configuration:config
	webView's setAutoresizingMask:((current application's NSViewWidthSizable as integer) + (current application's NSViewHeightSizable as integer))
	
	set fileURL to current application's NSURL's fileURLWithPath:htmlPath
	set dirURL to current application's NSURL's fileURLWithPath:vaultPath
	webView's loadFileURL:fileURL allowingReadAccessToURL:dirURL
	
	win's setContentView:webView
	win's makeKeyAndOrderFront:(missing value)
	current application's NSApp's activateIgnoringOtherApps:true
end run

on windowWillClose:notification
	quit
end windowWillClose:


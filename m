Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796099395;
	b=EtPRinBCTB6BDzzvVq9Rio6bRZPQWUytwhuqSWzIQLlEeY0yIy+Z8fGb0hNjolvxwP7B
	 TuZr7idCMRslN2A5grF7ZalBOnywd7ZkLW3SZaP3hkjOvvtP2zTnT8JUDr3vWIMBFWcBK
	 J3tQ+UgllP8LC2HmPj6/4xdHG5qwAQ4iaU8/NmILc3oa+52I+0S+qE+Ku4tw7itHrYmXe
	 eHGa4xDRc1X5hnGhTmWl+8/tWWBlZLMNr8xjirkv19jLEe1b2th3PNfea6W7MmL+sJJcC
	 pYvOrjCAiVk+WaUrq1Xr0pp3oRWur16F4tFpG234ckU74OSBeBddEAJG+mmVOBQAqxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796099395;
	h=Received:DKIM-Signature:Content-Type:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:Content-Language:To:Cc:References:From:
	 In-Reply-To;
	bh=36Q4rb6t0yus0xS+r11NkuHhzE9Z0jiRqjNiODnX5s0=;
	b=bggyL61eqOcKdEOQJWo1UYECdawwca4hKJnP6apsg+bwZZMm1P7AhkSqRCTETA3DGgqC
	 qfcdpu6nZBvBqJgFHmiiORUJH5FoAN+e2XNcVx9Q2PZFgN5w6diPlVpPxIURa+xz9ACk6
	 WAnfP89xxPt9aze6+A6l3K6z5Yhc3b6TuiDmX1Bn1elWUrBn7BzoSCsXIbO8nSzS/Ub6B
	 eiI1pC24IpBqj3R1OuqVJfR6m7kH5QqAJ+hTAUBihbP6tmiGtxueboWKxvJtZRmLbYIom
	 0acNibod0XKe45B/g3fRm2nUbGagoweYX4SxCKUE5xOXFkKuaWnucrJbYdPBesEFRAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=omhfvN1A;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6719D606A31A
	for <linux-usb@vger.kernel.org>; Tue,  1 Dec 2026 04:29:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=omhfvN1A
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AA4611F000C1;
	Tue,  1 Dec 2026 04:29:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796099395;
	bh=36Q4rb6t0yus0xS+r11NkuHhzE9Z0jiRqjNiODnX5s0=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=omhfvN1AUsh1vi0XD6DvThkv7OZyt3DKLgdx7ZGKYj5LDDV+WQxIbEaCI4f+cYzHD
	 5QTgViafHc94b6b5HLLb6tJfp5VbUV2ZtDfoblokQGxF1C4cD0LC+Ai4n2k+bsz356
	 L/slujS4Ni+SVLcUHwHguIyXF33RUq8Q5Vx05lWU2a9oHimAqoVTf4eBIBMQ0vxf9r
	 4+micKj+q5F8+64VjSFzxWHHnP9QhJovlsY/+WgYNALLwqHpL/g8vaBsD0xbMcaQWd
	 Ug4VnBeVlVfBCCPh3wjWmWH5P5I4hQbw5eOYM2x726DOsPBoOANCtjY2/BDtvxVRuF
	 FPMuLZMd13+1A==
Content-Type: multipart/mixed; boundary="------------YUPHlUR2HfzkYXKV7EBDiwc5"
Message-ID: <23779328-dbcf-4e22-a6c0-3ad79a367b9d@kernel.org>
Date: Mon, 30 Nov 2026 22:29:52 -0600
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [REGRESSION/BUG] thunderbolt: ASM4242 fails to restore DP tunnel
 after resume on Ryzen 8700G (7.4-rc4)
Content-Language: en-US
To: =?UTF-8?Q?Achim_L=C3=B6bbert?= <aloebbert@gmx.de>,
 Mika Westerberg <mika.westerberg@linux.intel.com>
Cc: linux-usb@vger.kernel.org
References: <UCVQtIkrSxeOKGOgiChTpA@gmx.de> <k7uRJRaAQqmUmtg0ECqwWg@gmx.de>
 <af5f9b79-5386-4d0f-af10-d903f91c3c95@kernel.org>
 <M_M6ExAFSL2bkAE8yye4Lg@gmx.de>
From: Mario Limonciello <superm1@kernel.org>
In-Reply-To: <M_M6ExAFSL2bkAE8yye4Lg@gmx.de>

This is a multi-part message in MIME format.
--------------YUPHlUR2HfzkYXKV7EBDiwc5
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 11/30/26 13:16, Achim Löbbert wrote:
> Hi Mario,
> 
> On Sunday, 29. November 2026 04:36:45 CET Mario Limonciello wrote:
>>
>> A few ideas.
>>
>> 1) Can you force a modeset after resume?  You can do this with a CLI
>> tool like modetest if you don't have a drm master running.  Or you can
>> do it from your compositor (like kwin or mutter).
> 
> No, because after resume kscreen-doctor complains that there are no output
> screens. Sorry for not providing exact output but it aborts momentarily after
> resume when remotely accessing the machine by ssh.
> 
> Before suspend it produced this:
> Output: 1 DP-2 68382564-284f-4c12-80de-9c08948d1c05
>      enabled
>      connected
>      priority 1
>      DisplayPort
>      replication source:0
>      Modes:  1:3840x2160@60.00!  2:3840x2160@120.00*  3:3840x2160@119.88
> 4:3840x2160@120.00  5:3840x2160@60.00  6:3840x2160@59.94  7:3840x2160@50.00
> 8:3840x2160@30.00  9:3840x2160@29.97  10:3840x2160@25.00  11:3840x2160@24.00
> 12:3840x2160@23.98  13:2560x1440@120.00  14:2560x1440@59.95
> 15:1920x1200@59.88  16:1920x1080@120.00  17:1920x1080@119.88
> 18:1920x1080@60.00  19:1920x1080@60.00  20:1920x1080@59.94  21:1920x1080@50.00
> 22:1920x1080@30.00  23:1920x1080@29.97  24:1920x1080@25.00  25:1920x1080@24.00
> 26:1920x1080@23.98  27:1600x1200@60.00  28:1680x1050@59.95  29:1600x900@60.00
> 30:1280x1024@75.03  31:1280x1024@60.02  32:1280x800@59.81  33:1152x864@75.00
> 34:1280x720@60.00  35:1280x720@59.94  36:1280x720@50.00  37:1024x768@75.03
> 38:1024x768@60.00  39:800x600@75.00  40:800x600@60.32  41:720x576@50.00
> 42:720x480@60.00  43:720x480@59.94  44:640x480@75.00  45:640x480@60.00
> 46:640x480@59.94  47:640x480@59.94
>      Custom modes: None
>      Geometry: 0,0 2649x1490
>      Scale: 1.45
>      Rotation: 1
>      Overscan: 0
>      Vrr: Never
>      RgbRange: Automatic
>      HDR: incapable
>      Wide Color Gamut: incapable
>      ICC profile: none
>      Color profile source: sRGB
>      Color power preference: prefer efficiency and performance
>      Brightness control: supported, set to 40% and dimming to 100%
>      Color resolution: automatic (10), range: [8; 16] bits per color
>      Allow EDR: unsupported
>      Sharpness control: unsupported
>      Automatic brightness: unsupported
>      Auto Rotate Policy: incapable
>      Adaptive backlight modulation: unsupported
> 
>> If a modeset makes it work I'd guess we're missing an HPD event to
>> trigger all the GPU driver actions.  Maybe at the end of
>> tb_add_dp_resources()?  Or right after where it was placed in
>> tb_restore_children()?  Not sure.
> 
> Related to this, output of
> $ for i in /sys/class/drm/card0-DP-*/status; do echo "$i: $(cat $i)"; done
> 
> Before suspend:
> /sys/class/drm/card0-DP-1/status: disconnected
> /sys/class/drm/card0-DP-2/status: connected
> /sys/class/drm/card0-DP-3/status: disconnected
> /sys/class/drm/card0-DP-4/status: disconnected
> /sys/class/drm/card0-DP-5/status: disconnected
> /sys/class/drm/card0-DP-6/status: disconnected
> 
> After resume:
> /sys/class/drm/card0-DP-1/status: disconnected
> /sys/class/drm/card0-DP-2/status: disconnected
> /sys/class/drm/card0-DP-3/status: disconnected
> /sys/class/drm/card0-DP-4/status: disconnected
> /sys/class/drm/card0-DP-5/status: disconnected
> /sys/class/drm/card0-DP-6/status: disconnected
> 
>> 2) I guess I would say try drm.debug=0x106 and then let's see what
>> events show up during the resume cycle to confirm this too.
> 
> Please find dmesg with with 'drm.debug=0x106 thunderbolt.dyndbg=+p' attached.
> Seems like verbosity made dmesg ringbufer overflow, but the suspend/resume
> cycle is still contained.
> 
> One more observation, the following suspend/resume script seems to fix it:
> means a single keypress wakes the system up and the unlock screen is displayed
> after about 20-50 seconds randomly, but very reliably:
> 
> #!/bin/sh
> # File: /etc/elogind/system-sleep/99-bolt-wake.sh
> 
> # USB controller: ASMedia Technology Inc. ASM4242 USB 4 / Thunderbolt 3 Host
> Router (rev 01)
> PCI_ADDR="0000:71:00.0"
> 
> case "$1" in
>    pre)  # suspend
>      if [ -e "/sys/bus/pci/drivers/thunderbolt/$PCI_ADDR" ]; then
>        echo "$PCI_ADDR" > /sys/bus/pci/drivers/thunderbolt/unbind
>      fi
>      ;;
>    post)  #resume
>      if [ ! -e "/sys/bus/pci/drivers/thunderbolt/$PCI_ADDR" ]; then
>        echo "$PCI_ADDR" > /sys/bus/pci/drivers/thunderbolt/bind
>      fi
>      # Wait up to 5s for the USB4 DP tunnel + amdgpu hotplug to report
> "connected"
>      for (( i=0; $i < 50; i++ )); do
>        if grep -q "^connected$" /sys/class/drm/card0-DP-*/status 2>/dev/null;
> then
>          break
>        fi
>        sleep 0.1
>      done
>      ;;
> esac
> 
> BR, Achim

Can you have a try with this patch to force replug events?  I think it 
should help on top of Mika's other inline patch.  Whether it should be a 
quirk or some other form can be up for discussion.  Let's see if the 
concept works.
--------------YUPHlUR2HfzkYXKV7EBDiwc5
Content-Type: text/x-patch; charset=UTF-8;
 name="0001-thunderbolt-Re-plug-ASM4242-DP-tunnels-once-system-r.patch"
Content-Disposition: attachment;
 filename*0="0001-thunderbolt-Re-plug-ASM4242-DP-tunnels-once-system-r.pa";
 filename*1="tch"
Content-Transfer-Encoding: base64

RnJvbSBhMTcwYjhhNjM4YjQ2NGNiNmJiYmJkNmU4ZWE5ZTE2ZjIwMDdmNjU1IE1vbiBTZXAg
MTcgMDA6MDA6MDAgMjAwMQpGcm9tOiBNYXJpbyBMaW1vbmNpZWxsbyA8bWFyaW8ubGltb25j
aWVsbG9AYW1kLmNvbT4KRGF0ZTogTW9uLCAzMCBOb3YgMjAyNiAyMjoyNTowNSAtMDYwMApT
dWJqZWN0OiBbUEFUQ0hdIHRodW5kZXJib2x0OiBSZS1wbHVnIEFTTTQyNDIgRFAgdHVubmVs
cyBvbmNlIHN5c3RlbSByZXN1bWUgaXMKIGNvbXBsZXRlCk1JTUUtVmVyc2lvbjogMS4wCkNv
bnRlbnQtVHlwZTogdGV4dC9wbGFpbjsgY2hhcnNldD1VVEYtOApDb250ZW50LVRyYW5zZmVy
LUVuY29kaW5nOiA4Yml0CgpFdmVuIHdpdGggdGhlIERQIElOIHJlc291cmNlcyBhZGRlZCBi
YWNrIGR1cmluZyByZXN1bWUsIHRoZSBEZWxsIFUzMjI1UUUKY29ubmVjdGVkIHRvIGFuIEFT
TWVkaWEgQVNNNDI0MiBob3N0IHJvdXRlciBvbiBhIFJ5emVuIDg3MDBHIGRlc2t0b3AKb25s
eSBjb21lcyBiYWNrIGFmdGVyIHRoZSBmaXJzdCBzdXNwZW5kL3Jlc3VtZSBjeWNsZS4gT24g
dGhlIGZvbGxvd2luZwpjeWNsZXMgdGhlIERQIHR1bm5lbCBpcyBlc3RhYmxpc2hlZCBqdXN0
IGZpbmUgYnV0IGFtZGdwdSBrZWVwcyByZXBvcnRpbmcKZXZlcnkgRFAgY29ubmVjdG9yIGFz
IGRpc2Nvbm5lY3RlZCB1bnRpbCB0aGUgaG9zdCByb3V0ZXIgaXMgdW5ib3VuZCBhbmQKYm91
bmQgYWdhaW4gZnJvbSBhIHBvc3QtcmVzdW1lIGhvb2suCgpUaGUgbG9ncyBmcm9tIHRoZSB3
b3JraW5nIGFuZCB0aGUgZmFpbGluZyBjeWNsZXMgYXJlIGlkZW50aWNhbCBmcm9tIHRoZQp0
aHVuZGVyYm9sdCBwb2ludCBvZiB2aWV3LiBXaGF0IGlzIGRpZmZlcmVudCBpcyB0aGUgdGlt
aW5nIHJlbGF0aXZlIHRvCnRoZSBHUFUgZHJpdmVyLiBUaGUgdGh1bmRlcmJvbHQgZHJpdmVy
IHJlc3VtZXMgaW4gdGhlIG5vaXJxIHBoYXNlIGFuZAp0aGUgRFAgdHVubmVsIGlzIHJlLWNy
ZWF0ZWQgcmlnaHQgYWZ0ZXIgdGhhdC4gVGhlIERQIElOIGFkYXB0ZXIgZG9lcwpub3QgYXNz
ZXJ0IEhQRCB0b3dhcmQgdGhlIERQIHNvdXJjZSBiZWZvcmUgaXRzIERQUlggY2FwYWJpbGl0
aWVzIHJlYWQKaXMgY29tcGxldGUsIHdoaWNoIG9uIHRoZSBBU000MjQyIHRha2VzIGNsb3Nl
IHRvIGEgc2Vjb25kOgoKICBbICAxMzkuNzA3NDE3XSB0aHVuZGVyYm9sdCAwMDAwOjcxOjAw
LjA6IHJlc3VtZSBmaW5pc2hlZAogIFsgIDEzOS43MDk5NzVdIHRodW5kZXJib2x0IDAwMDA6
NzE6MDAuMDogMDoxMCA8LT4gMToxMyAoRFApOiBhY3RpdmF0aW5nCiAgWyAgMTQwLjU4NzU2
OV0gYW1kZ3B1IDAwMDA6NzI6MDAuMDogW2RybV0gRE1VQiBoYXJkd2FyZSBpbml0aWFsaXpl
ZDogdmVyc2lvbj0weDA4MDA2NTAwCiAgWyAgMTQwLjY4ODMwNF0gdGh1bmRlcmJvbHQgMDAw
MDo3MTowMC4wOiAwOjEwIDwtPiAxOjEzIChEUCk6IERQUlggY2FwYWJpbGl0aWVzIHJlYWQg
Y29tcGxldGVkCiAgWyAgMTQwLjg4MzgyN10gUE06IHJlc3VtZSBkZXZpY2VzIHRvb2sgMC45
OTAgc2Vjb25kcwoKVGhhdCBpcyBleGFjdGx5IHdoZW4gYW1kZ3B1IHJ1bnMgaXRzIHJlc3Vt
ZSB0aW1lIGNvbm5lY3RvciBkZXRlY3Rpb24KKGFib3V0IDAuOSBzIGFmdGVyIHRoZSB0aHVu
ZGVyYm9sdCByZXN1bWUgaW4gdGhlIGRybS5kZWJ1ZyBsb2cpLiBXaGVuCnRoZSBIUEQgY29t
ZXMgYWZ0ZXIgdGhlIGRldGVjdGlvbiBidXQgYmVmb3JlIHRoZSBIUEQgaW50ZXJydXB0cyBh
cmUKZW5hYmxlZCBhZ2FpbiB0aGUgcGx1ZyBpcyBzaW1wbHkgbG9zdCwgYW5kIHRoZSBtb25p
dG9yIHN0YXlzIGJsYWNrLgpSZS1iaW5kaW5nIHRoZSBkcml2ZXIgYWZ0ZXIgcmVzdW1lIHdv
cmtzIHJlbGlhYmx5IGJlY2F1c2UgdGhlIHR1bm5lbCwKYW5kIHRoZXJlZm9yZSB0aGUgSFBE
LCB0aGVuIGNvbWVzIGFmdGVyIHRoZSBHUFUgaXMgZnVsbHkgcmVzdW1lZC4KCkZvcmNlIGEg
SFBEIHRvd2FyZCB0aGUgRFAgc291cmNlIGZyb20gdGhlIFBNIGNvbXBsZXRlKCkgY2FsbGJh
Y2ssIHdoaWNoCnJ1bnMgYWZ0ZXIgZXZlcnkgZHJpdmVyIGhhcyByZXN1bWVkOiB0ZWFyIGRv
d24gdGhlIERQIHR1bm5lbHMgdGhhdCB3ZXJlCmNyZWF0ZWQgd2hpbGUgdGhlIHN5c3RlbSB3
YXMgcmVzdW1pbmcgYW5kIGNyZWF0ZSB0aGVtIGFnYWluLiBUaGlzCmRlLWFzc2VydHMgSFBE
IHRvd2FyZCB0aGUgR1BVIGFuZCBhc3NlcnRzIGl0IGFnYWluIG9uY2UgdGhlIG5ldyB0dW5u
ZWwKaXMgdXAsIHdoaWNoIHRoZSBHUFUgZHJpdmVyIG5vdyBoYW5kbGVzIGFzIGFuIG9yZGlu
YXJ5IGhvdHBsdWcuCgpMaW1pdCB0aGlzIHRvIHRoZSBBU000MjQyIHdpdGggYSBxdWlyayBm
b3Igbm93LiBJbnRlbCBob3N0IHJvdXRlcnMgc2VuZApwbHVnIGV2ZW50cyBmb3IgdGhlIERQ
IElOIGFkYXB0ZXJzIHRoZW1zZWx2ZXMgYW5kIG5vIHByb2JsZW1zIGhhdmUgYmVlbgpyZXBv
cnRlZCB3aXRoIHRoZW0sIHNvIHRoZXJlIGlzIG5vIHJlYXNvbiB0byBhZGQgYW4gZXh0cmEg
dW5wbHVnL3BsdWcKY3ljbGUgdG8gdGhvc2UuCgpSZXBvcnRlZC1ieTogQWNoaW0gTMO2YmJl
cnQgPGFsb2ViYmVydEBnbXguZGU+Ckxpbms6IGh0dHBzOi8vbG9yZS5rZXJuZWwub3JnL2xp
bnV4LXVzYi9VQ1ZRdElrclN4ZU9LR09naUNoVHBBQGdteC5kZS8KLS0tCiBkcml2ZXJzL3Ro
dW5kZXJib2x0L3F1aXJrcy5jIHwgMTUgKysrKysrKysKIGRyaXZlcnMvdGh1bmRlcmJvbHQv
dGIuYyAgICAgfCA3MyArKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysKIGRy
aXZlcnMvdGh1bmRlcmJvbHQvdGIuaCAgICAgfCAgNSArKysKIDMgZmlsZXMgY2hhbmdlZCwg
OTMgaW5zZXJ0aW9ucygrKQoKZGlmZiAtLWdpdCBhL2RyaXZlcnMvdGh1bmRlcmJvbHQvcXVp
cmtzLmMgYi9kcml2ZXJzL3RodW5kZXJib2x0L3F1aXJrcy5jCmluZGV4IDI3MjI5MThlMGUw
OTUuLjg3MTJmYTQ2NjQ4MWMgMTAwNjQ0Ci0tLSBhL2RyaXZlcnMvdGh1bmRlcmJvbHQvcXVp
cmtzLmMKKysrIGIvZHJpdmVycy90aHVuZGVyYm9sdC9xdWlya3MuYwpAQCAtNTIsNiArNTIs
MTIgQEAgc3RhdGljIHZvaWQgcXVpcmtfYmxvY2tfcnBtX2luX3JlZHJpdmUoc3RydWN0IHRi
X3N3aXRjaCAqc3cpCiAJdGJfc3dfZGJnKHN3LCAicHJldmVudGluZyBydW50aW1lIFBNIGlu
IERQIHJlZHJpdmUgbW9kZVxuIik7CiB9CiAKK3N0YXRpYyB2b2lkIHF1aXJrX2RwX3JlcGx1
Z19hZnRlcl9yZXN1bWUoc3RydWN0IHRiX3N3aXRjaCAqc3cpCit7CisJc3ctPnF1aXJrcyB8
PSBRVUlSS19EUF9SRVBMVUdfQUZURVJfUkVTVU1FOworCXRiX3N3X2RiZyhzdywgInJlLXBs
dWdnaW5nIERQIHR1bm5lbHMgYWZ0ZXIgc3lzdGVtIHJlc3VtZVxuIik7Cit9CisKIHN0YXRp
YyB2b2lkIHF1aXJrX3N0dWNrX3BlbmRpbmcoc3RydWN0IHRiX3N3aXRjaCAqc3cpCiB7CiAJ
c3RydWN0IHRiX3BvcnQgKnBvcnQ7CkBAIC0xMzUsNiArMTQxLDE1IEBAIHN0YXRpYyBjb25z
dCBzdHJ1Y3QgdGJfcXVpcmsgdGJfcXVpcmtzW10gPSB7CiAJICogaW50ZXJmYWNlIGFkYXB0
ZXIuCiAJICovCiAJeyAweDE3NGMsIDB4MjQyOCwgMHgwMDAwLCAweDAwMDAsIHF1aXJrX3N0
dWNrX3BlbmRpbmcgfSwKKwkvKgorCSAqIEFTTWVkaWEgQVNNNDI0MiBEUCBJTiBhZGFwdGVy
cyBkbyBub3QgZ2VuZXJhdGUgcGx1ZyBldmVudHMgYW5kCisJICogdGhleSBhc3NlcnQgSFBE
IHRvd2FyZCB0aGUgRFAgc291cmNlIG9ubHkgb25jZSB0aGUgRFAgdHVubmVsIGlzCisJICog
ZXN0YWJsaXNoZWQgYW5kIHRoZSBEUFJYIGNhcGFiaWxpdGllcyByZWFkIGhhcyBjb21wbGV0
ZWQuIEFmdGVyCisJICogc3lzdGVtIHJlc3VtZSB0aGF0IGhhcHBlbnMgd2hpbGUgdGhlIEdQ
VSBkcml2ZXIgbWF5IHN0aWxsIGJlCisJICogcmVzdW1pbmcsIHNvIHRoZSBHUFUgY2FuIG1p
c3MgdGhlIEhQRCBhbmQgdGhlIG1vbml0b3Igc3RheXMKKwkgKiBibGFjay4gUmUtcGx1ZyB0
aGUgRFAgdHVubmVscyBvbmNlIHJlc3VtZSBpcyBjb21wbGV0ZS4KKwkgKi8KKwl7IDB4MTc0
YywgMHgyNDI4LCAweDAwMDAsIDB4MDAwMCwgcXVpcmtfZHBfcmVwbHVnX2FmdGVyX3Jlc3Vt
ZSB9LAogfTsKIAogLyoqCmRpZmYgLS1naXQgYS9kcml2ZXJzL3RodW5kZXJib2x0L3RiLmMg
Yi9kcml2ZXJzL3RodW5kZXJib2x0L3RiLmMKaW5kZXggZWE1NjllNTU0ZDQ5ZS4uZDVjYWRk
MTNhZDc2YyAxMDA2NDQKLS0tIGEvZHJpdmVycy90aHVuZGVyYm9sdC90Yi5jCisrKyBiL2Ry
aXZlcnMvdGh1bmRlcmJvbHQvdGIuYwpAQCAtNTcsNiArNTcsOSBAQCBNT0RVTEVfUEFSTV9E
RVNDKGFzeW1fdGhyZXNob2xkLAogICoJCSAgICBldmVudHMgYW5kIGV4aXQgaWYgdGhpcyBp
cyBub3Qgc2V0IChpdCBuZWVkcyB0bwogICoJCSAgICBhY3F1aXJlIHRoZSBsb2NrIG9uZSBt
b3JlIHRpbWUpLiBVc2VkIHRvIGRyYWluIHdxCiAgKgkJICAgIGFmdGVyIGNmZyBoYXMgYmVl
biBwYXVzZWQuCisgKiBAZHBfcmVwbHVnX3BlbmRpbmc6IERQIHR1bm5lbHMgZXN0YWJsaXNo
ZWQgd2hpbGUgdGhlIHN5c3RlbSB3YXMKKyAqCQkgICAgICAgcmVzdW1pbmcgbmVlZCB0byBi
ZSByZS1wbHVnZ2VkIG9uY2UgdGhlIHJlc3VtZQorICoJCSAgICAgICBpcyBjb21wbGV0ZSAo
c2VlIHRiX2NvbXBsZXRlKCkpLgogICogQHJlbW92ZV93b3JrOiBXb3JrIHVzZWQgdG8gcmVt
b3ZlIGFueSB1bnBsdWdnZWQgcm91dGVycyBhZnRlcgogICoJCSBydW50aW1lIHJlc3VtZQog
ICogQGdyb3VwczogQmFuZHdpZHRoIGdyb3VwcyB1c2VkIGluIHRoaXMgZG9tYWluLgpAQCAt
NjUsNiArNjgsNyBAQCBzdHJ1Y3QgdGJfY20gewogCXN0cnVjdCBsaXN0X2hlYWQgdHVubmVs
X2xpc3Q7CiAJc3RydWN0IGxpc3RfaGVhZCBkcF9yZXNvdXJjZXM7CiAJYm9vbCBob3RwbHVn
X2FjdGl2ZTsKKwlib29sIGRwX3JlcGx1Z19wZW5kaW5nOwogCXN0cnVjdCBkZWxheWVkX3dv
cmsgcmVtb3ZlX3dvcms7CiAJc3RydWN0IHRiX2JhbmR3aWR0aF9ncm91cCBncm91cHNbTUFY
X0dST1VQU107CiB9OwpAQCAtMzIyOSw2ICszMjMzLDggQEAgc3RhdGljIGludCB0Yl9yZXN1
bWVfbm9pcnEoc3RydWN0IHRiICp0YikKIAl0Yl9zd2l0Y2hfZW50ZXJfcmVkcml2ZSh0Yi0+
cm9vdF9zd2l0Y2gpOwogCSAvKiBBbGxvdyB0Yl9oYW5kbGVfaG90cGx1ZyB0byBwcm9ncmVz
cyBldmVudHMgKi8KIAl0Y20tPmhvdHBsdWdfYWN0aXZlID0gdHJ1ZTsKKwkvKiBEUCB0dW5u
ZWxzIGNyZWF0ZWQgZnJvbSBoZXJlIG9uIG1heSBuZWVkIHRvIGJlIHJlLXBsdWdnZWQgKi8K
Kwl0Y20tPmRwX3JlcGx1Z19wZW5kaW5nID0gdHJ1ZTsKIAl0Yl9kYmcodGIsICJyZXN1bWUg
ZmluaXNoZWRcbiIpOwogCiAJcmV0dXJuIDA7CkBAIC0zMjUwLDggKzMyNTYsNzAgQEAgc3Rh
dGljIGludCB0Yl90aGF3X25vaXJxKHN0cnVjdCB0YiAqdGIpCiAJcmV0dXJuIDA7CiB9CiAK
Ky8qCisgKiB0Yl9yZXBsdWdfZHBfdHVubmVscygpIC0gRm9yY2UgSFBEIHRvd2FyZCB0aGUg
RFAgc291cmNlIGFmdGVyIHJlc3VtZQorICogQHRiOiBEb21haW4gc3RydWN0dXJlCisgKgor
ICogRFAgdHVubmVscyBhcmUgcmUtZXN0YWJsaXNoZWQgZWFybHkgZHVyaW5nIHN5c3RlbSBy
ZXN1bWUsIGZyb20KKyAqIHRiX3Jlc3VtZV9ub2lycSgpIGFuZCB0aGUgaG90cGx1ZyBldmVu
dHMgcHJvY2Vzc2VkIHJpZ2h0IGFmdGVyIGl0LgorICogVGhlIERQIElOIGFkYXB0ZXIgYXNz
ZXJ0cyBIUEQgdG93YXJkIHRoZSBEUCBzb3VyY2UgKEdQVSkgb25seSBvbmNlCisgKiB0aGUg
dHVubmVsIGlzIHVwIGFuZCwgb24gVVNCNCwgYWZ0ZXIgdGhlIERQUlggY2FwYWJpbGl0aWVz
IHJlYWQgaGFzCisgKiBjb21wbGV0ZWQuIFRoYXQgY2FuIGxhbmQgaW4gdGhlIG1pZGRsZSBv
ZiB0aGUgR1BVIGRyaXZlciByZXN1bWUsCisgKiBhZnRlciBpdCBoYXMgYWxyZWFkeSBkb25l
IGl0cyBjb25uZWN0b3IgZGV0ZWN0aW9uIGJ1dCBiZWZvcmUgaXQgaXMKKyAqIHJlYWR5IHRv
IGhhbmRsZSBob3RwbHVnIGludGVycnVwdHMsIHNvIHRoZSBwbHVnIGlzIGxvc3QgYW5kIHRo
ZQorICogbW9uaXRvciBzdGF5cyBibGFjay4KKyAqCisgKiBUaGlzIGlzIGNhbGxlZCBmcm9t
IHRoZSBQTSBjb21wbGV0ZSgpIGNhbGxiYWNrLCBhZnRlciBhbGwgZHJpdmVycworICogaGF2
ZSByZXN1bWVkLiBUZWFyIGRvd24gYW5kIHJlLWNyZWF0ZSB0aGUgRFAgdHVubmVscyBvZiB0
aGUgcm91dGVycworICogdGhhdCBuZWVkIGl0LiBUaGlzIGRlLWFzc2VydHMgdGhlIEhQRCB0
b3dhcmQgdGhlIERQIHNvdXJjZSBhbmQKKyAqIGFzc2VydHMgaXQgYWdhaW4gb25jZSB0aGUg
bmV3IHR1bm5lbCBpcyB1cCwgd2hpY2ggdGhlIEdQVSBkcml2ZXIgbm93CisgKiBoYW5kbGVz
IGFzIGEgbm9ybWFsIGhvdHBsdWcuCisgKi8KK3N0YXRpYyB2b2lkIHRiX3JlcGx1Z19kcF90
dW5uZWxzKHN0cnVjdCB0YiAqdGIpCit7CisJc3RydWN0IHRiX2NtICp0Y20gPSB0Yl9wcml2
KHRiKTsKKwlzdHJ1Y3QgdGJfdHVubmVsICp0dW5uZWwsICpuOworCWJvb2wgcmVwbHVnID0g
ZmFsc2U7CisKKwlsb2NrZGVwX2Fzc2VydF9oZWxkKCZ0Yi0+bG9jayk7CisKKwlsaXN0X2Zv
cl9lYWNoX2VudHJ5X3NhZmVfcmV2ZXJzZSh0dW5uZWwsIG4sICZ0Y20tPnR1bm5lbF9saXN0
LCBsaXN0KSB7CisJCXN0cnVjdCB0Yl9zd2l0Y2ggKnN3OworCisJCWlmICghdGJfdHVubmVs
X2lzX2RwKHR1bm5lbCkpCisJCQljb250aW51ZTsKKworCQlzdyA9IHR1bm5lbC0+c3JjX3Bv
cnQtPnN3OworCQlpZiAoIShzdy0+cXVpcmtzICYgUVVJUktfRFBfUkVQTFVHX0FGVEVSX1JF
U1VNRSkpCisJCQljb250aW51ZTsKKworCQl0Yl90dW5uZWxfZGJnKHR1bm5lbCwgInJlLXBs
dWdnaW5nIHRvIGZvcmNlIEhQRCB0b3dhcmQgRFAgc291cmNlXG4iKTsKKwkJdGJfZGVhY3Rp
dmF0ZV9hbmRfZnJlZV90dW5uZWwodHVubmVsKTsKKwkJcmVwbHVnID0gdHJ1ZTsKKwl9CisK
KwlpZiAoIXJlcGx1ZykKKwkJcmV0dXJuOworCisJLyogVGhlIERQIElOL09VVCBhZGFwdGVy
cyBhcmUgc3RpbGwgaW4gdGhlIHJlc291cmNlIGxpc3QsIHBhaXIgdGhlbSBhZ2FpbiAqLwor
CXRiX3JlY2FsY19lc3RpbWF0ZWRfYmFuZHdpZHRoKHRiKTsKKwl0Yl90dW5uZWxfZHAodGIp
OworfQorCiBzdGF0aWMgdm9pZCB0Yl9jb21wbGV0ZShzdHJ1Y3QgdGIgKnRiKQogeworCXN0
cnVjdCB0Yl9jbSAqdGNtID0gdGJfcHJpdih0Yik7CisKKwkvKgorCSAqIEFsbCBkcml2ZXJz
LCBpbmNsdWRpbmcgdGhlIG9uZXMgZm9yIHRoZSBEUCBzb3VyY2VzLCBoYXZlCisJICogcmVz
dW1lZCBieSBub3cgc28gaXQgaXMgc2FmZSB0byByZS1wbHVnIHRoZSBEUCB0dW5uZWxzLgor
CSAqLworCWlmICh0Y20tPmRwX3JlcGx1Z19wZW5kaW5nKSB7CisJCXRjbS0+ZHBfcmVwbHVn
X3BlbmRpbmcgPSBmYWxzZTsKKwkJc2NvcGVkX2d1YXJkKG11dGV4LCAmdGItPmxvY2spCisJ
CQl0Yl9yZXBsdWdfZHBfdHVubmVscyh0Yik7CisJfQorCiAJLyoKIAkgKiBVbnJlZ2lzdGVy
IHVucGx1Z2dlZCBYRG9tYWlucyBhbmQgaWYgdGhlcmUgaXMgYSBjYXNlIHdoZXJlCiAJICog
YW5vdGhlciBkb21haW4gaXMgc3dhcHBlZCBpbiBwbGFjZSBvZiB1bnBsdWdnZWQgWERvbWFp
biB3ZQpAQCAtMzMwNyw2ICszMzc1LDExIEBAIHN0YXRpYyBpbnQgdGJfcnVudGltZV9yZXN1
bWUoc3RydWN0IHRiICp0YikKIAkJdGJfdHVubmVsX2FjdGl2YXRlKHR1bm5lbCk7CiAJdGJf
c3dpdGNoX2VudGVyX3JlZHJpdmUodGItPnJvb3Rfc3dpdGNoKTsKIAl0Y20tPmhvdHBsdWdf
YWN0aXZlID0gdHJ1ZTsKKwkvKgorCSAqIElmIHdlIGdldCBoZXJlIGZyb20gbmhpX2NvbXBs
ZXRlKCkgdGhlIERQIHNvdXJjZSBkcml2ZXJzIGhhdmUKKwkgKiBhbHJlYWR5IHJlc3VtZWQg
c28gbm8gbmVlZCB0byByZS1wbHVnIHRoZSBEUCB0dW5uZWxzLgorCSAqLworCXRjbS0+ZHBf
cmVwbHVnX3BlbmRpbmcgPSBmYWxzZTsKIAltdXRleF91bmxvY2soJnRiLT5sb2NrKTsKIAog
CS8qCmRpZmYgLS1naXQgYS9kcml2ZXJzL3RodW5kZXJib2x0L3RiLmggYi9kcml2ZXJzL3Ro
dW5kZXJib2x0L3RiLmgKaW5kZXggOGVkMzczZTk0YjY1Mi4uNmIyOTVmOGU2OWMyOCAxMDA2
NDQKLS0tIGEvZHJpdmVycy90aHVuZGVyYm9sdC90Yi5oCisrKyBiL2RyaXZlcnMvdGh1bmRl
cmJvbHQvdGIuaApAQCAtMjYsNiArMjYsMTEgQEAKICNkZWZpbmUgUVVJUktfTk9fQ0xYCQkJ
CQlCSVQoMSkKIC8qIE5lZWQgdG8ga2VlcCBwb3dlciBvbiB3aGlsZSBVU0I0IHBvcnQgaXMg
aW4gcmVkcml2ZSBtb2RlICovCiAjZGVmaW5lIFFVSVJLX0tFRVBfUE9XRVJfSU5fRFBfUkVE
UklWRQkJCUJJVCgyKQorLyoKKyAqIFJlLXBsdWcgRFAgdHVubmVscyBvZiB0aGUgcm91dGVy
IG9uY2Ugc3lzdGVtIHJlc3VtZSBpcyBjb21wbGV0ZSBzbworICogdGhhdCB0aGUgRFAgc291
cmNlIChHUFUpIGRvZXMgbm90IG1pc3MgdGhlIEhQRC4KKyAqLworI2RlZmluZSBRVUlSS19E
UF9SRVBMVUdfQUZURVJfUkVTVU1FCQkJQklUKDMpCiAKIC8qKgogICogc3RydWN0IHRiX252
bSAtIFN0cnVjdHVyZSBob2xkaW5nIE5WTSBpbmZvcm1hdGlvbgotLSAKMi40My4wCgo=

--------------YUPHlUR2HfzkYXKV7EBDiwc5--

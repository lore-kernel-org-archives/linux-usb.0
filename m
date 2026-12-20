Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797783638;
	b=4HqGSe7lPH8RsAxaTCDWhlabO1aN5EvXX8zKhjoU9ze/9+v1GeH7NGNknNnYBUHfTIdD
	 mMTR19LvO9X+SkVxROFjOda/RH94IN9ZCIhd46X45t8XzdtcrF0QvetsMS7rTUxNSo3AS
	 qQL3qSPRugiyhPZhh5VREiGAPw19rfvjpN3XjVA7NMeHxxRtZzY8KZu6MBzKnrZDIlxlj
	 TiGlwo5PtTkmqvVExMbD3j3ZYQ/S4UbwUfxlBlvmJ4xrJ2/S/YWVUgsvHOQtKwf7mekvM
	 EN4JAd0jjugUiKtZEnSqe2U2Gq3ZGiOEYBRA43mVSPxKcOC6BWWLFnqGiTK8mIFp3kw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797783638;
	h=Received:DKIM-Signature:Received:From:To:Subject:Date:
	 X-Bugzilla-Reason:X-Bugzilla-Type:X-Bugzilla-Watch-Reason:
	 X-Bugzilla-Product:X-Bugzilla-Component:X-Bugzilla-Version:
	 X-Bugzilla-Keywords:X-Bugzilla-Severity:X-Bugzilla-Who:
	 X-Bugzilla-Status:X-Bugzilla-Resolution:X-Bugzilla-Priority:
	 X-Bugzilla-Assigned-To:X-Bugzilla-Flags:X-Bugzilla-Changed-Fields:
	 Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:X-Bugzilla-URL:Auto-Submitted:MIME-Version;
	bh=ZTJqVh9ZicYTpNcfj8NNDV4IByKPaQWY5EH8rT81sjg=;
	b=AkfDx6/afk7xQCieJQar793/q0Oc0vuSoRiyRQ5Mx62cqHmr5FNoEmv+nGWf8mAbtMhw
	 4mZFOnXYi+S0iHdUHvV9HQQSHSBlFdQU9C21/HroXV0f47IGNZxpMAYC0K4s2Sdm6ohRj
	 jz0tXWpPS1QjJUMyigZFpw66oZT5hHXe8pXlNnXfI+NBUciVmkEOsuvm/2iiFDjLm9NTk
	 IKy8Rm38cGck3ybAjAFCIpwi5ZUF9Q/KcqJ53Uc0rT/uyKzw3kn33cQEaeh43wDsHwMod
	 OYPLnq9Fo+rmyjMpezXgo7ls4oEDUQdgUNWDyMtv8PTYxnIkqeecYmfGH1Nrwd92MBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a9rBMncw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71B7F606A31A
	for <linux-usb@vger.kernel.org>; Sun, 20 Dec 2026 16:20:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a9rBMncw
Received: by smtp.kernel.org (Postfix) with ESMTPS id 0A8111F000D9
	for <linux-usb@vger.kernel.org>; Sun, 20 Dec 2026 16:20:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797783638;
	bh=ZTJqVh9ZicYTpNcfj8NNDV4IByKPaQWY5EH8rT81sjg=;
	h=From:To:Subject:Date:In-Reply-To:References;
	b=a9rBMncwF4rGT0x2HW07ei8pExrjaQfQg6+nNAflN2kZ2xOZvN85cBnbbK0NXTB3V
	 8l/8H44+dpcJsbpl4uMG9J2RgXQTLtX8YN+i1i76ezbTqnwuGwu6AE2Yv/duVva9fY
	 tj2kXqDTxl6kjiZO/gni92uT6HSNZsUtypo2htrEB/U7Sgy64pegiJQ+UEhav4vfZe
	 T6k0wEMIU0Y3l9PzZ4mFDwBh3IMxgSD5aWjEmVS4BDfnKy9aDMDaEPEpP/h01HIFCY
	 hl2OkyYQjRKzaUoyYfJRK3bHYaCD9rT8MQqfZOSuhIzPH2SXNG28on8f5+ppM7VVoZ
	 ge7f7pGcRYK0g==
Received: by aws-us-west-2-korg-bugzilla-alma10-1.codeaurora.org (Postfix, from userid 48)
	id F2FFF240069E; Sun, 20 Dec 2026 16:20:37 +0000 (UTC)
From: bugzilla-daemon@kernel.org
To: linux-usb@vger.kernel.org
Subject: [Bug 222453] Mbox2 firmware 1.40 not recognized in kernel 6.8.0-101
 with Linux Mint 22.3
Date: Sun, 20 Dec 2026 16:20:37 +0000
X-Bugzilla-Reason: None
X-Bugzilla-Type: changed
X-Bugzilla-Watch-Reason: AssignedTo drivers_usb@kernel-bugs.kernel.org
X-Bugzilla-Product: Drivers
X-Bugzilla-Component: USB
X-Bugzilla-Version: 2.5
X-Bugzilla-Keywords: 
X-Bugzilla-Severity: normal
X-Bugzilla-Who: sa7cnd@pk2.se
X-Bugzilla-Status: NEW
X-Bugzilla-Resolution: 
X-Bugzilla-Priority: P3
X-Bugzilla-Assigned-To: drivers_usb@kernel-bugs.kernel.org
X-Bugzilla-Flags: 
X-Bugzilla-Changed-Fields: 
Message-ID: <bug-222453-208809-BB5NLgBWMH@https.bugzilla.kernel.org/>
In-Reply-To: <bug-222453-208809@https.bugzilla.kernel.org/>
References: <bug-222453-208809@https.bugzilla.kernel.org/>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Bugzilla-URL: https://bugzilla.kernel.org/
Auto-Submitted: auto-generated
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

https://bugzilla.kernel.org/show_bug.cgi?id=3D222453

--- Comment #2 from Poul (sa7cnd@pk2.se) ---
Update: root cause of silent playback identified. Capture works, playback is
silent. MIDI works (correction to my earlier note).

DEVICE
Digidesign Mbox 2 (USB 0dba:3000, firmware 1.40), full-speed.
Linux 6.8.0-101-generic (Linux Mint 22.3 / Ubuntu 24.04 base).
Workaround in use: options snd-usb-audio delayed_register=3D0dba3000:0
(without it the composite quirk registers the card with no PCM devices).

SYMPTOM
Playback: device registers and streams correctly (speaker-test at hw:M2,0,
48000 Hz, S24_3BE completes, periods advance, no errors; hw_params shows
state RUNNING) but no audio reaches any output. Hardware verified fine
(capacitors, pots, analog output stage; knob wiggling produces hum in the
headphones, so the DAC-to-ear path is powered and alive).
Capture: fully functional. arecord -D plughw:M2,0 records the mic input
correctly at 48 kHz / 24-bit. So the ADC path works while the DAC path is
silent.
MIDI: registers and works (arecordmidi/aconnect show "Mbox 2 MIDI 1",
kernel client, playback and capture ports). In some earlier enumerations
the ports did not appear; not reproducible reliably, so no separate claim.

ROOT CAUSE
sound/usb/quirks.c, mbox2_setup_48_24_magic(): the control sequence that
configures the device's DAC path has mismatched pipe/request directions.
First transfer uses usb_rcvctrlpipe() with bRequestType 0x22
(host-to-device), producing at every enumeration:

    usb 3-14: BOGUS control dir, pipe 80000b80 doesn't match bRequestType 22

The USB core rejects such transfers (same failure class as the usbtmc and
plusb fixes, CVE-2022-48834 / CVE-2023-52742), so the message never reaches
the device. Transfers 2-4 use usb_sndctrlpipe() with bRequestType 0xa2
(device-to-host), mismatched in the opposite direction. All snd_usb_ctl_msg=
()
return values are ignored, so the sequence fails silently while the driver
still logs "Digidesign Mbox 2: 24bit 48kHz". Code verified unchanged in
current mainline sound/usb/quirks.c (same as the original 2013 merge).

FIX CANDIDATE
Correct the pipe directions in mbox2_setup_48_24_magic() (first transfer
should use usb_sndctrlpipe if the request is an OUT write; intent of
transfers 2-4 may need confirmation from the original reverse engineering).
Also consider checking snd_usb_ctl_msg() return values.

SECONDARY ISSUE: fwupd DFU re-probe breaks the card
fwupd's DFU plugin claims/detaches the device's DFU interface via libusb.
After any such probe (e.g. sudo systemctl restart fwupd), the card
re-enumerates without PCM devices, even with the delayed_register
workaround. Disabling the DFU plugin avoids it. Worth coordinating between
fwupd and the kernel driver; possibly a udev/kernel re-probe ordering issue.

IMPACT
Every Digidesign Mbox 2 owner on kernels with the control-direction check
gets a card that appears to work but produces no sound.

--=20
You are receiving this mail because:
You are watching the assignee of the bug.=

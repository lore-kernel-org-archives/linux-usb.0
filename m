Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797780641;
	b=yy5WTzTD7V6cKovLN5SQ3sTVOcGqo6S3TMNa9K5+lPUkZ13Wc7mXn5kXsfPyyo67zQJA
	 7ozsaSaA0Ra7m3trJRIUxJOp6bvIlw0MODVe/tda0+d7cH9pVAy5EIZ8CAYhkoIfe+XaM
	 H4NNhDW0sv9VlUn9KFxHkNnRV9uIm2+7FiBri5RiTbTSIcm5Sn9K4vWIwAdBd8W6O2ouW
	 1BFp0T+bi0+cwY4lT6gsjlVm6Fj9cblByk8o6WZxfryKsoHlQr/8IMY382656w5x8Q6xG
	 KIRui0VNrgQZnpQQE2xq8AysaCH6pKA519sqvib1wHjgxe/q7qKUNkycquiCrd4YjiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797780641;
	h=Received:DKIM-Signature:Received:From:To:Subject:Date:
	 X-Bugzilla-Reason:X-Bugzilla-Type:X-Bugzilla-Watch-Reason:
	 X-Bugzilla-Product:X-Bugzilla-Component:X-Bugzilla-Version:
	 X-Bugzilla-Keywords:X-Bugzilla-Severity:X-Bugzilla-Who:
	 X-Bugzilla-Status:X-Bugzilla-Resolution:X-Bugzilla-Priority:
	 X-Bugzilla-Assigned-To:X-Bugzilla-Flags:X-Bugzilla-Changed-Fields:
	 Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:X-Bugzilla-URL:Auto-Submitted:MIME-Version;
	bh=7zWb/ffvdXvFHuPqAZ+bFEMU49wkAb6zrvwjghEtchU=;
	b=WijaFpwbwWW/Bd0iB8O+ak8/ph7sEKl3shiToGxl9TWdGQsuuNVRrHxQUtNSR1EhjLMT
	 U7wFwF0jNEULzF9L6XN1VE6I1cfK59NT7YXn3Lx2d9F2cPfy2I6XNKIjt/kkw75ALOtpr
	 OC5HDk48NtRRSLoR6SgRzEo4ZnJ8QK6uE0BHKB1lJQZGKECHsRkgDK9Enfm/8aoKv0jgz
	 bjsum0ALTnqq8XqSwJjFw+LbpOholoozyGNy7l7S+QIuCxmHLXNjqzILnlkoomN+p+GYJ
	 wUcYhsCD1eq6fwbDghG53HMP9dDZboNwD/3x4CFR9Na7vi/KDO3lO8JL8VP/GpS7jjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="LLu4/AI7";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72360606A31A
	for <linux-usb@vger.kernel.org>; Sun, 20 Dec 2026 15:30:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LLu4/AI7
Received: by smtp.kernel.org (Postfix) with ESMTPS id 0595B1F000D9
	for <linux-usb@vger.kernel.org>; Sun, 20 Dec 2026 15:30:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797780641;
	bh=7zWb/ffvdXvFHuPqAZ+bFEMU49wkAb6zrvwjghEtchU=;
	h=From:To:Subject:Date:In-Reply-To:References;
	b=LLu4/AI7FN+aM5I3cJ4lxPRKOv7Jqn0E6ul4CrvUO+EkljAAWrMZpkkQdKJnEzVPl
	 YILbPqS7DFBrbXn6m03jkczvlXCieehVXVo/AC3VjTtHVNnlc7A9/pPhlfKjxJIKFM
	 JQyuMSwnz4J8C4OUBAzRh3Qbs/aQ/y+9Sbqk/CK3aFNHzFDOCYXUhjec0HuTPlc60l
	 /Yj3sm5UnwZUlULNSclwHeCXgRsYfM4HRqI9J3agXIVUbuRiYsfQPBnk3Qihoqov2m
	 t1RlSBx24bX5NIYNIvk7/ovZwcXkN7ELgLJr+sm5P3Pcs5GUnMvaEL1UsH6kcITKpU
	 SHEgLJQcdgG9g==
Received: by aws-us-west-2-korg-bugzilla-alma10-1.codeaurora.org (Postfix, from userid 48)
	id EFA73240069E; Sun, 20 Dec 2026 15:30:40 +0000 (UTC)
From: bugzilla-daemon@kernel.org
To: linux-usb@vger.kernel.org
Subject: [Bug 222453] Mbox2 firmware 1.40 not recognized in kernel 6.8.0-101
 with Linux Mint 22.3
Date: Sun, 20 Dec 2026 15:30:40 +0000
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
Message-ID: <bug-222453-208809-6GZZdoyTCf@https.bugzilla.kernel.org/>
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

--- Comment #1 from Poul (sa7cnd@pk2.se) ---
After further investigation:

ALSA: usb-audio: Digidesign Mbox 2: playback silent, control transfers in
mbox2_setup_48_24_magic have wrong pipe direction

Update: root cause of silent playback identified.

SYMPTOM
Device registers and streams correctly (speaker-test at hw:M2,0, 48000 Hz,
S24_3BE completes with no errors, /proc/asound/.../hw_params shows state
RUNNING)
but no audio reaches the outputs. Hardware verified fine (caps, pots, analog
stage live; knob wiggling produces hum in headphones, so DAC-to-ear path
works).

ROOT CAUSE
sound/usb/quirks.c, mbox2_setup_48_24_magic(): the control sequence that
configures the device's DAC path has mismatched pipe/request directions.
The first transfer uses usb_rcvctrlpipe() with bRequestType 0x22
(host-to-device), producing at boot:

    usb 3-14: BOGUS control dir, pipe 80000b80 doesn't match bRequestType 22

The USB core rejects such transfers (same failure class as the usbtmc and
plusb fixes, CVE-2022-48834 / CVE-2023-52742), so the message never reaches
the device. Transfers 2-4 use usb_sndctrlpipe() with bRequestType 0xa2
(device-to-host), i.e. mismatched in the opposite direction. All return
values of snd_usb_ctl_msg() are ignored, so the whole sequence fails
silently while the driver still logs "Digidesign Mbox 2: 24bit 48kHz".
Verified present in current mainline sound/usb/quirks.c, not an
Ubuntu-specific regression.

FIX CANDIDATE
Correct the pipe directions in mbox2_setup_48_24_magic() (first transfer
should use usb_sndctrlpipe if the request is genuinely an OUT write; the
intent of each transfer may need confirmation from the original reverse
engineering). Also consider checking snd_usb_ctl_msg() return values.

SECONDARY ISSUES (same device)
- No rawmidi port registers (arecordmidi -l shows only Midi Through), despi=
te
  the Mbox 2 quirk listing a MIDI interface.
- Card breaks after fwupd probes its DFU interface via libusb: any
  claim/detach of interface 0 leaves the card without PCM devices, even with
  delayed_register workaround. Reproduce: sudo systemctl restart fwupd.

--=20
You are receiving this mail because:
You are watching the assignee of the bug.=

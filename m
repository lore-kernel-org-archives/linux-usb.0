Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796168255;
	b=3LAc1qOf0GA9Vt+0XniLkNHFdcQJmXfFC1rHRBif8XFD019wt7YzhUgSYGxca5KuG7hs
	 8v6S4hvVR9nGnYhvrBe0Y3+9WeznU4/+Y+OAp9HqC4GTsfHD13xV3fdQoUuT6AHfQfnVx
	 a+WvPtHuhhn6CKOB0xRIbZ6ypnWNDUhH7iNOq3BJhK9vKn5HwKGlKYie+1ROn7hADu6CS
	 9ooaUmVx6q2HXZRT9/vCbROuPhUNQtGiSXfLLyCMJRDD8r1IuDPkxLlHrDVG88U/PHWwd
	 bcJzzhRC0SnNvkbsUdUnWd4g/IBeqEhRmg8bUcPDJgoEUQL3emfeKy1bG2Tcd4ewdmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796168255;
	h=Received:DKIM-Signature:Received:From:To:Subject:Date:
	 X-Bugzilla-Reason:X-Bugzilla-Type:X-Bugzilla-Watch-Reason:
	 X-Bugzilla-Product:X-Bugzilla-Component:X-Bugzilla-Version:
	 X-Bugzilla-Keywords:X-Bugzilla-Severity:X-Bugzilla-Who:
	 X-Bugzilla-Status:X-Bugzilla-Resolution:X-Bugzilla-Priority:
	 X-Bugzilla-Assigned-To:X-Bugzilla-Flags:X-Bugzilla-Changed-Fields:
	 Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:X-Bugzilla-URL:Auto-Submitted:MIME-Version;
	bh=ZFZKEBkI9wfTYIBu9d3p5BMK8p4Ig4mx3uDGOzrhmUw=;
	b=4tinyCWAdOhDSxi3rsXFIXN0RvRk8oZdzNSVwBrL97bpcJIjzK77ie46lvxaZAM+cn4z
	 PytkLTI9J6RvATT55WDrz53ETNvcjQhU0yOHwYPk6uOntD887c5jepP9a7nxAEksTw8HR
	 5LgsBNjrdXN878KGLwlUai5uGubwthcas0ZcTp7gPZiT3HoV1qfhM/vjzPGJSrW83zrGW
	 FvaOV0VHsQU2AmhXcCcE7bXGUrwIQE3/xX3ymg+oXGfHWPBz3RJ1hxI5QBwYZVD6w+ikS
	 CyYtJWGHAWJQ8Yxo/a72Zwfnhj2r6sObI4ket0SGUO4QnU9KwqzrDsU8PSk1pfuVv/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=obpk5Hll;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA965606A31A
	for <linux-usb@vger.kernel.org>; Tue,  1 Dec 2026 23:37:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=obpk5Hll
Received: by smtp.kernel.org (Postfix) with ESMTPS id 9723F1F00893
	for <linux-usb@vger.kernel.org>; Tue,  1 Dec 2026 23:37:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796168255;
	bh=ZFZKEBkI9wfTYIBu9d3p5BMK8p4Ig4mx3uDGOzrhmUw=;
	h=From:To:Subject:Date:In-Reply-To:References;
	b=obpk5HlliOOAB1xga8oR1CwLrOm49ZYiGHnsFGFHZMVnnUXmE+cNP9VTCBNZ3S9yB
	 +cAfHcwFoIbvZFMLM6ePVlR0+0uRD8vHt9f2d5BXfItLDmEz8o9d0JPFxMll55OLfP
	 xf55drEEnjPZ+VIUfHY4EGnp9MZtE+hu+74ftk2jV7goZfk60ll3/RdA7iAi0GtHbO
	 dc3EF5HyAnJon+YfcCKMKULyLDRzSMw1AZMoUhtJn6GdVQp8ABB0onT4/AyBdAJgWa
	 up/6+aVemipmC9EEUcTExz2djtB1NksNM63T07mKn4MMZ9la4rXaynqzZzYEUkqFDa
	 eKOkkk28gaiFw==
Received: by aws-us-west-2-korg-bugzilla-alma10-1.codeaurora.org (Postfix, from userid 48)
	id 92D49240040E; Tue,  1 Dec 2026 23:37:35 +0000 (UTC)
From: bugzilla-daemon@kernel.org
To: linux-usb@vger.kernel.org
Subject: [Bug 222328] xhci: ASMedia ASM2142/ASM3142 [1b21:2142] skips
 transfer event for bulk TRB before link TRB -> UVC stream (Elgato 4K X, 10
 Gbps) stalls with "not part of TD"
Date: Tue, 01 Dec 2026 23:37:35 +0000
X-Bugzilla-Reason: None
X-Bugzilla-Type: changed
X-Bugzilla-Watch-Reason: AssignedTo drivers_usb@kernel-bugs.kernel.org
X-Bugzilla-Product: Drivers
X-Bugzilla-Component: USB
X-Bugzilla-Version: 2.5
X-Bugzilla-Keywords: 
X-Bugzilla-Severity: normal
X-Bugzilla-Who: drastic-vivid-7557@shy.email
X-Bugzilla-Status: NEW
X-Bugzilla-Resolution: 
X-Bugzilla-Priority: P3
X-Bugzilla-Assigned-To: drivers_usb@kernel-bugs.kernel.org
X-Bugzilla-Flags: 
X-Bugzilla-Changed-Fields: 
Message-ID: <bug-222328-208809-pecRiq1STX@https.bugzilla.kernel.org/>
In-Reply-To: <bug-222328-208809@https.bugzilla.kernel.org/>
References: <bug-222328-208809@https.bugzilla.kernel.org/>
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

https://bugzilla.kernel.org/show_bug.cgi?id=3D222328

--- Comment #7 from drastic-vivid-7557@shy.email ---
Tested attachment 311645 ("A more complete fix"), and it still works.

Kernel: 7.3.5-ogc3.1.fc45 (Bazzite / OGC), rebuilt from the same tree and
config with only this patch.
Probe shows the new quirk set on the ASM3142 [1b21:2142]:
  xhci_hcd 0000:04:00.0: hcc params 0x0200ef80 hci version 0x110 quirks
0x0008000000800010

ffmpeg v4l2 capture, 10 s per mode, Elgato 4K X plugged directly into the
ASM3142 port:

Elgato at 5 Gbps (0fd9:009c):
  NV12  1920x1080@60 : 588 frames (58.8 fps)
  MJPEG 3840x2160@60 : 567 frames in 9.7 s (~58 fps)
  NV12  3840x2160@30 : 283 frames in 9.7 s (~29 fps)

Elgato at 10 Gbps (0fd9:009b), after a replug:
  NV12  1920x1080@60 : 587 frames (58.7 fps)
  NV12  3840x2160@60 : 559 frames (55.8 fps)
  MJPEG 3840x2160@60 : 568 frames in 9.7 s (~58.5 fps)

"not part of TD": 0 for the whole boot. No other xhci errors.

More than happy to be credited, My name is Alfie Frost & my email address is
alfie@nightmail.uk.

Thanks again!

--=20
You are receiving this mail because:
You are watching the assignee of the bug.=

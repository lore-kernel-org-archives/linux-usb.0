Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798785305;
	b=fugZ556B9tUGnJwZRSGbmrMZ1FYdlMfIh+QAgA2KHcWB4I4dnR5/l+4TjzavGQJas7Cv
	 eCdkLAEClxW/fuc64q69191U/7+N+QJxH2N8lkv9FQceXr+TQj5Dpw9VTPgENohazywaz
	 uFRA/tRJuzoQ1ySwHaiiO36h/b6EWBDoFkSuQm7mwI9JMWKYO852y0MllI22nfeLLk2O1
	 IZMZ1OymELT8bF2WwsCwRdCGyJbOO8AAb2UTlGivcobaOt0tbiNunnyDerbwEFDNiwUzC
	 NukBHhFsPcy76pEGAHZcCbWQjtCd9HmwqpQojoGubXFB6tI1vVPa//9Yn41Tn3gHODA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798785305;
	h=Received:DKIM-Signature:Received:From:To:Subject:Date:
	 X-Bugzilla-Reason:X-Bugzilla-Type:X-Bugzilla-Watch-Reason:
	 X-Bugzilla-Product:X-Bugzilla-Component:X-Bugzilla-Version:
	 X-Bugzilla-Keywords:X-Bugzilla-Severity:X-Bugzilla-Who:
	 X-Bugzilla-Status:X-Bugzilla-Resolution:X-Bugzilla-Priority:
	 X-Bugzilla-Assigned-To:X-Bugzilla-Flags:X-Bugzilla-Changed-Fields:
	 Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:X-Bugzilla-URL:Auto-Submitted:MIME-Version;
	bh=nQIsCG82IVTgF7H67wC4daamcrW8w5sn0DLQh9m4tIE=;
	b=iCIjsgAXg2/5wUOuv01vVm/5N92j4xESpogqSRmHcTPkpeAgie4kUJgxwqlWP4a9k9IF
	 HGiw9HkR5v7BdmjkCLydqZQXXRCjEzHpq/PwxJroGq8rzwJdkONVOuK5QG2/7uNvvzGuu
	 l8S3SEMNTjhzm/HILj9ZT8r0qwoU/6s0XYKc+80QwajV9+2ZmO6zGHzHEbBRsVxV32xol
	 D6ppCOrY3Lb8hm4nK4Y4f3duQ3fx39xe013kw2bcZDrc2zPdRZlfVq4qOehl+2ip/gF0y
	 f5YuuMdMpZUJdu5F1i5wLqcbFFrMQwP7RZoj4i13IOwrIeuEu3C7CG1INzoR3hHuhpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Kuv1KrQU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26080606A31F
	for <linux-usb@vger.kernel.org>; Fri,  1 Jan 2027 06:35:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Kuv1KrQU
Received: by smtp.kernel.org (Postfix) with ESMTPS id ACBFF1F000D1
	for <linux-usb@vger.kernel.org>; Fri,  1 Jan 2027 06:35:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798785304;
	bh=nQIsCG82IVTgF7H67wC4daamcrW8w5sn0DLQh9m4tIE=;
	h=From:To:Subject:Date:In-Reply-To:References;
	b=Kuv1KrQUIqEMNfjSgce28LktaQfxxwi348N/rPRpKOQANxLAs1Sez6GIpQQJh/e7s
	 fIbEsq4zZpvDrEx9t1WoIWvHcBGY+MySfSB/5tRzLh5Vu1k/sjkNwqt/HErPSZ1apG
	 nYHMFwS38tNEFCNo9ffD63nWLhEoKHJkqd6ED5Bmq/QXeGjQ0sEBFW820JVR8c63bJ
	 +JQ9Jl9VX+BckwEhcqCwQC6thrXxMT5zJN4zZqWRwmVz/QfWNyRK9UmtTzUPxDr4Wy
	 3JXjActcyj/uGDhmt/4SrYOrz42k+NFDCRl/xu3cpmdYr929XevF/XoMVjvTSJWwTg
	 lRvuAHRziw5IQ==
Received: by aws-us-west-2-korg-bugzilla-alma10-1.codeaurora.org (Postfix, from userid 48)
	id 9F46B240069F; Fri,  1 Jan 2027 06:35:04 +0000 (UTC)
From: bugzilla-daemon@kernel.org
To: linux-usb@vger.kernel.org
Subject: [Bug 220936] ASMedia ASM4242 USB 3.2 xHCI Controller gives command
 timeout
Date: Fri, 01 Jan 2027 06:35:04 +0000
X-Bugzilla-Reason: None
X-Bugzilla-Type: changed
X-Bugzilla-Watch-Reason: AssignedTo drivers_usb@kernel-bugs.kernel.org
X-Bugzilla-Product: Drivers
X-Bugzilla-Component: USB
X-Bugzilla-Version: 2.5
X-Bugzilla-Keywords: 
X-Bugzilla-Severity: normal
X-Bugzilla-Who: evorster@gmail.com
X-Bugzilla-Status: NEW
X-Bugzilla-Resolution: 
X-Bugzilla-Priority: P3
X-Bugzilla-Assigned-To: drivers_usb@kernel-bugs.kernel.org
X-Bugzilla-Flags: 
X-Bugzilla-Changed-Fields: cc
Message-ID: <bug-220936-208809-BbZdSR9ZhO@https.bugzilla.kernel.org/>
In-Reply-To: <bug-220936-208809@https.bugzilla.kernel.org/>
References: <bug-220936-208809@https.bugzilla.kernel.org/>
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

https://bugzilla.kernel.org/show_bug.cgi?id=3D220936

Evert Vorster (evorster@gmail.com) changed:

           What    |Removed                     |Added
----------------------------------------------------------------------------
                 CC|                            |evorster@gmail.com

--- Comment #13 from Evert Vorster (evorster@gmail.com) ---
Another report: ASUS ROG Strix G733PYV laptop, kernel 7.3.11-arch1-2

(Comment prepared with LLM assistance from the actual journal/kernel logs; =
the
log excerpts were verified against them.)

Hardware:
- ASUS ROG Strix G733PYV_G733PYV, BIOS G733PYV.336 (10/01/2025)
- Linux 7.3.11-arch1-2 (Arch)
- 07:00.0 USB controller [0c03]: ASMedia Technology Inc. Device [1b21:242c]
(rev 01)
  Subsystem: ASUSTeK Computer Inc. Device [1043:20af]
  Kernel driver in use: xhci_hcd
- Parent bridges: 05:00.0 (1b21:242a), 06:02.0 (1b21:242b)
- Buses 1 and 2 belong to this controller; after the failure below, both we=
re
deregistered and the laptop's USB-C ports stopped working.

Failure (boot -1; the controller was empty =E2=80=94 only root hubs, no USB=
 device
attached during that boot):
17:01:04 systemd[989]: Started Steam.
17:01:04 steam[2935]: steam.sh[2916]: Starting SteamRT3 Steam
17:01:06 xhci_hcd 0000:07:00.0: Clearing Run/Stop bit failed -110
17:01:06 xhci_hcd 0000:07:00.0: PM: suspend_common(): xhci_pci_suspend retu=
rns
-110
17:01:06 xhci_hcd 0000:07:00.0: can't suspend (hcd_pci_runtime_suspend retu=
rned
-110)

This happened 59 seconds after kernel boot (17:00:07), 2 seconds after Steam
started, with no USB device attached. That matches the Steam-start/autosusp=
end
trigger mentioned in comment 9, here with native SteamRT3 rather than Flatp=
ak.
This was the first xHCI error in that boot; dynamic debug was not enabled, =
so I
can't say whether any earlier suspend/resume cycles succeeded. Afterwards
runtime_status was "error".

Recovery attempts (unbind/rebind and PCI reset):
08:14:36 xhci_hcd 0000:07:00.0: Host halt failed, -110
08:14:36 xhci_hcd 0000:07:00.0: Host controller not halted, aborting reset.
08:14:36 xhci_hcd 0000:07:00.0: can't setup: -110
08:14:36 xhci_hcd 0000:07:00.0: init 0000:07:00.0 fail, -110
08:14:36 xhci_hcd 0000:07:00.0: probe with driver xhci_hcd failed with error
-110

Writing 1 to /sys/bus/pci/devices/0000:07:00.0/reset returned success, but
binding the driver again still failed with the same -110 messages (08:15:32=
).
Only a cold power cycle (full power-off, charger disconnected, then boot)
recovered the controller.

Workaround: setting power/control=3Don for 0000:07:00.0 keeps it active. Af=
ter
applying that (via dynamic-power-daemon), runtime_suspended_time has stayed=
 0
and the failure has not recurred so far.

Full boot and recovery journal excerpts are available if useful.

--=20
You are receiving this mail because:
You are watching the assignee of the bug.=

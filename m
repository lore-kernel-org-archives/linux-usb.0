Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798614483;
	b=Atdco7H0MZCsdvEkcppqJBXMSWy44V9y8BdROjT3E+PvZnKmbPZediH2ivSqWwj561ha
	 7JheFB2F8I+1qJXeA/QMd2pvdehRDxlco+0IJ/4nygvA9SRM/C2Bc/+2of1wPf2HmJy4k
	 S9S9hbqsYZhHsKr/SKco7VLg6+ivHamceGTEBwuvJ6FJWOLx4vVA6uwZluNdmHpBTRJYs
	 /RfS+dSdRfgBTG3z26ifC5yK1MH6wz1jPUQfTtvnhNxcdp+KYYOj4PDQLKzi0s4YZNSg8
	 /8yZNkTRMT9qsQqp+rONISwPnvJN512XMiR4LoFLZ5o1z+RRAWASCfEF9p2yKrit5Fw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798614483;
	h=Received:DKIM-Signature:Received:From:To:Subject:Date:
	 X-Bugzilla-Reason:X-Bugzilla-Type:X-Bugzilla-Watch-Reason:
	 X-Bugzilla-Product:X-Bugzilla-Component:X-Bugzilla-Version:
	 X-Bugzilla-Keywords:X-Bugzilla-Severity:X-Bugzilla-Who:
	 X-Bugzilla-Status:X-Bugzilla-Resolution:X-Bugzilla-Priority:
	 X-Bugzilla-Assigned-To:X-Bugzilla-Flags:X-Bugzilla-Changed-Fields:
	 Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:X-Bugzilla-URL:Auto-Submitted:MIME-Version;
	bh=8C6idint9gX8Ao6BXaPnbRKYf0dWANiExyZUaTGN6kw=;
	b=4m2hPEv5EGGywYRfWxdOu1R+nBVUDR6E8U42j7Ext1WVi2/6b43Zu5EVs8QwqPpefQDA
	 t4qaW2Qhy91DjldqN/n0kspBNkdrBy4rZsMRRtOuzRjuamaa6URpMGwWi8SsxQzn8NcAa
	 8coFiG7bcla+afC/Ij2SXUSaPKviThNT+jMZo8Sb9bc0fQH8d9hvdqNY1y8YxUTzqVrC+
	 g4l2pPCSrS59WEQHq4zoFMXE5ja/DOMYGBMRisg985VYioNnYyBhSB/EYdu/aECnlJp9U
	 xLD5J5sCdVbiG6GndrDKRwZVN8vUIkjSkexbqkE+vG8+1HWxxv6WHeTIb9vgkWhkEYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K4Rwm4QX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FE54606A31F
	for <linux-usb@vger.kernel.org>; Wed, 30 Dec 2026 07:08:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K4Rwm4QX
Received: by smtp.kernel.org (Postfix) with ESMTPS id 15D8A1F000D9
	for <linux-usb@vger.kernel.org>; Wed, 30 Dec 2026 07:08:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798614483;
	bh=8C6idint9gX8Ao6BXaPnbRKYf0dWANiExyZUaTGN6kw=;
	h=From:To:Subject:Date:In-Reply-To:References;
	b=K4Rwm4QX+ufEOkMQ+K1OrcAqy3vnAzMlSw/gAWGtA4aXIKK1HfVEU1JbmDHT6wSxS
	 RnsFuhF6Z/jM8pIw8hJlFzdqgE8KNvwjVYGGoAFmvZYQTS9hBvB0OLVpRKankHPdco
	 HkLAyiC+8409WVHSc7wQZ4n18RgkM8XvXN6/KHXGYn4H0nU/VnvIYMVpNpcJVjTwf9
	 OlHNd73rfiLoioziPmkXty5bnNZR1In4rhMMYi9q+BhzfNg3btKwDsfv8xS2JNtKfd
	 1EsTqlYXpwPZ2imZvw+DgGpy+h5DSXjq101e0Cbm710bv1NsEv3/UqEAeiihly9CBT
	 CkusytWVnkgZg==
Received: by aws-us-west-2-korg-bugzilla-alma10-1.codeaurora.org (Postfix, from userid 48)
	id 10F20240069E; Wed, 30 Dec 2026 07:08:03 +0000 (UTC)
From: bugzilla-daemon@kernel.org
To: linux-usb@vger.kernel.org
Subject: [Bug 221142] ucsi_acpi actively breaks USB-C PD charging on Lenovo
 Legion Pro 7 (Arrow Lake)
Date: Wed, 30 Dec 2026 07:08:02 +0000
X-Bugzilla-Reason: None
X-Bugzilla-Type: changed
X-Bugzilla-Watch-Reason: AssignedTo drivers_usb@kernel-bugs.kernel.org
X-Bugzilla-Product: Drivers
X-Bugzilla-Component: USB
X-Bugzilla-Version: 2.5
X-Bugzilla-Keywords: trivial
X-Bugzilla-Severity: normal
X-Bugzilla-Who: jarris@post.cz
X-Bugzilla-Status: NEW
X-Bugzilla-Resolution: 
X-Bugzilla-Priority: P3
X-Bugzilla-Assigned-To: drivers_usb@kernel-bugs.kernel.org
X-Bugzilla-Flags: 
X-Bugzilla-Changed-Fields: cc
Message-ID: <bug-221142-208809-0ygaRPfmJ4@https.bugzilla.kernel.org/>
In-Reply-To: <bug-221142-208809@https.bugzilla.kernel.org/>
References: <bug-221142-208809@https.bugzilla.kernel.org/>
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

https://bugzilla.kernel.org/show_bug.cgi?id=3D221142

Jaroslav Bolek (jarris@post.cz) changed:

           What    |Removed                     |Added
----------------------------------------------------------------------------
                 CC|                            |jarris@post.cz

--- Comment #5 from Jaroslav Bolek (jarris@post.cz) ---
A related but different EC/UCSI symptom on another Legion Pro 7 16IAX10H
(83F5),
possibly useful for the EC-layer investigation in comment #4. Here charging
itself was not the problem: after a boot with a USB-C charger connected, the
firmware leaves a phantom PD partner on UCSI connector 2 and never notifies=
 its
removal.

System
------
  DMI:    LENOVO 83F5, Legion Pro 7 16IAX10H, board LNVNB161216
  BIOS:   Q7CN83WW (09/24/2026, release 1.83), EC firmware release 1.80
  Kernel: 7.3.11 (ucsi_acpi), UCSI ports report PD 3.0, Type-C 1.3

Topology
--------
  ACPI declares two UCSI connectors, \_SB.UBTC.CR01 and \_SB.UBTC.CR02
  (TTUP >=3D 2).

  Connector 1 =3D typec port0, bound to usb2-port1, usb3-port1, usb4_port1
                (the physical Thunderbolt/USB-C port).
  Connector 2 =3D typec port1, no USB port bound (its _PLD matches no USB p=
ort),
                no connector change event ever seen on it.

Observed
--------
  ucsi-source-psy-USBC000:00N/online and /sys/class/typec/portN-partner:

  Case                                     Connector 1      Connector 2
  ---------------------------------------  ---------------  ----------------
  1. boot without USB-C                    0                0
  2. then plug a USB-C PD charger          1 + partner      0
  3. then unplug                           0                0
  4. boot with the USB-C charger plugged   1 + partner      1 + partner (*)
  5. then unplug                           0                1 + partner,
                                                            stuck until the
                                                            next boot
  6. in state 5: modprobe -r ucsi_acpi &&
     modprobe ucsi_acpi                    0                0 (cleared)

  (*) connector 2: status Charging, current_now 3250000, partner
      usb_power_delivery_revision 0.0

  udevadm monitor during plug/unplug shows change events only for
  ucsi-source-psy-USBC000:001, never for ucsi-source-psy-USBC000:002.

Interpretation
--------------
  At init the PPM reports a connected PD partner on connector 2 too when the
  notebook boots on USB-C power, but on the unplug it raises the connector
  change only for connector 1. GET_CONNECTOR_STATUS for connector 2 itself =
is
  correct (a reload of the driver clears it), so the kernel is never told to
  re-read connector 2. The ucsi core behaves as specified (it re-reads only=
 the
  connector in CCI, all connectors only on resume); the missing notificatio=
n is
  in the firmware.

Impact
------
  ucsi-source-psy-USBC000:002 stays online, UPower reports "on-battery: no"=
 and
  the desktop stays in the AC state although the notebook runs on the batte=
ry.
  The Lenovo WMI charge mode (GetPowerChargeMode / IsACFitForOC) reports the
  battery mode correctly.

ADPT
----
  ADP0 (_PSR returns EC0.ADPT) on a USB-C PD charger was 0 in one session a=
nd 1
  in another with the same charger (the Lenovo WMI charge mode reported the
  battery mode in both), which may relate to the ADPT clearing described in
  comment #4.

Possible kernel-side mitigations (independent of the charging drops)
--------------------------------------------------------------------
  - a quirk for 83F5 ignoring connector 2 (no USB port bound, never notifie=
d),
    or
  - re-checking the other connectors (ucsi_check_connection) when a connect=
or
    change arrives, as done on resume.

--=20
You are receiving this mail because:
You are watching the assignee of the bug.=

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.122
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795885327;
	b=2zlemSmn8uW4ySRVjMr2IIOiDI6k3BDrUL0q1Rt6j7tmQNTLmWJhpCrqkquKTLAwqFY8
	 9AlzOJHSc0K0G4K3OQcrAevetuhKAqpqkVZ7Xx/HaqNNcWy3KkgznXt5uwLVwsoHhO4mW
	 2gSoY/XcQUePJdAp4TB6mrw5kNglggEakyhaQMnloZ/Z14e3Tl9WSa/PMgbzfK1/loZpa
	 R/iOElxAUYxTt46W8kV1SjEDNasz2hlhZRUCqREJJpH5WOYBtBWHyIGvynVDnVfIcOZ4o
	 x21zZYF408xsUMbCzQvYjc9mTLG4sdBDBHyWUMmr2+fyiaZE6FA4DKRMAkf6gSdd9cQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795885327;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=o4+MnM8o7w9cgYFonJvZuZIaAQfwMiy4Z7+NsThZvj8=;
	b=wVK4ds15BciJhRFzPRZzP9BaZ6jAlJlVWrQXcxcD8UKdv90GFFMsJbc1b3nPZizTmmu/
	 HkgmohZ+zFibv0bTnrE9yKWOUajl5iPd/jqcwTDAW5g39t+sXAg9Ge70m3Oz0w7fjnVTR
	 PCERI9IhWXDx1JYCtrkMbtEIm0iyN7V2BVTqUg/qnmzbdG7DGERQBJ8bruOlyT2vh8pCp
	 sv/fGjK9Rh8mJIPxQgEeS76qj46xsLIbps/iRTsQsKhL7+p5x9bND56F9ZOHV7dpgHdK+
	 eKLMIpglFDwu+exfwvSuFlcHNoWgxvYhccOcNzrSozR/HwWO1C8pBdUKSvg/UXz+PoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=kSkd6FWF;
	arc=none smtp.remote-ip=109.224.244.122
Received: from mail-244122.protonmail.ch (mail-244122.protonmail.ch [109.224.244.122])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C473606A31C
	for <linux-usb@vger.kernel.org>; Sat, 28 Nov 2026 17:02:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C473606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=kSkd6FWF
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1795885323; x=1796144523;
	bh=o4+MnM8o7w9cgYFonJvZuZIaAQfwMiy4Z7+NsThZvj8=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=kSkd6FWFlay1ZYm6Sk9bJmauvo9z8aAXiL4lS/0TbaZ5q0AkeCrhGibaTLHlnks4Y
	 PAbXp2lBZrbVgFxlWcY+vu/ncK7aCOrEEDhSAhBJdSL8ey/RWdGtC1EIeYuVQ8Wzyr
	 2R8fj8zxSdOv1wq0ikfC0okOVmzFH5frurHCQsZcSdNG35BzuUUlFJ9vEHy5vr9/Vk
	 HZxKyl8t/FCoqjkMqY0fJoJLRrbXgb8F0lYEBbN+ErPKydqQ4MU85hy/zgFNvc40wA
	 +63qDVmJ7Al6Rtm9RINAAnVp4SFvpR9YBrT9cMsA9VSJHdpsbhLhWz7ZRnY+D5DC0h
	 P6HfxBWcpagcw==
Date: Sat, 28 Nov 2026 17:01:59 +0000
To: Mika Westerberg <westeri@kernel.org>, Andreas Noever <andreas.noever@gmail.com>, Yehezkel Bernat <YehezkelShB@gmail.com>
From: mrmrossi@proton.me
Cc: "linux-usb@vger.kernel.org" <linux-usb@vger.kernel.org>
Subject: thunderbolt: second DP tunnel permanently reduced while first tunnel's DPRX read is pending (tiled 5K display comes up split)
Message-ID: <_0_W0GHFt6viW8yCcgiCp8r9tge7rTvTPnOWoLaqMZfWLzjJVv2XlmzCibmFiJEkEzi67jJFy7RlLlnExGlpmXny7E_BKiCrDZfg3Fm53y4=@proton.me>
Feedback-ID: 100081184:user:proton
X-Pm-Message-ID: 36cc68434f2ff202f9328fc79998a5144eff43b6
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Hi,
first of all, this is a report Claude created, had a quick review and it lo=
oks legit so I decided to report as the workaround actually fixed the issue=
.

Here you have it:

On an Alder Lake laptop with an LG UltraWide 5K (Thunderbolt 3, tiled
2x1, two SST DP streams), the second DP tunnel is often reduced to HBR x4
when the monitor connects. The right tile then comes up with a different
link rate and bpp than the left one, i915 does not enable transcoder port
sync for the tile group, and the picture is split and flickering until
the next replug. Roughly 3 out of 5 replugs fail.

Hardware / software
-------------------
- Lenovo ThinkPad X1 Carbon Gen 10, Alder Lake-P Iris Xe [8086:46a6], i915
- LG UltraWide 5K, TB3 device vendor=3D0x1e device=3D0x1112, connected dire=
ctly
- Thunderbolt link 20 Gb/s x2, software connection manager
- Kernel 7.3.4 and 7.3.6 (Fedora 45, no Fedora patches to
=C2=A0 drivers/thunderbolt); also seen on 7.3.4 Fedora 44
- Happens with both bw_alloc_mode=3D1 (default) and bw_alloc_mode=3D0

Root cause
----------
When tunnel 2 is set up before tunnel 1's DPRX capability read has
completed, tunnel 1 is accounted at the full DP IN/OUT capability (HBR3 x4
=3D 25920 Mb/s), although the sink only does HBR2 x4. Tunnel 2 gets the
remaining 10080 Mb/s and is reduced to HBR x4. Once the DPRX read
completes, tunnel 1 drops to 17280 Mb/s and ~18.7 Gb/s is free again, but
tunnel 2 is never re-expanded.

Failing sequence (thunderbolt.dyndbg=3D+p, bw_alloc_mode=3D0):

=C2=A0 0:5 <-> 1:10 (DP): activating
=C2=A0 0:5 <-> 1:10 (DP): DPRX read timeout
=C2=A0 0:5 <-> 1:10 (DP): consumed bandwidth 0/25920 Mb/s
=C2=A0 available bandwidth for new DP tunnel 36000/10080 Mb/s
=C2=A0 0:6 <-> 1:11 (DP): activating
=C2=A0 0:6 <-> 1:11 (DP): bandwidth reduced to 2700 Mb/s x4 =3D 8640 Mb/s
=C2=A0 0:5 <-> 1:10 (DP): DPRX capabilities read completed
=C2=A0 0:5 <-> 1:10 (DP): consumed bandwidth 0/17280 Mb/s
=C2=A0 0:6 <-> 1:11 (DP): DPRX read timeout
=C2=A0 0:6 <-> 1:11 (DP): consumed bandwidth 0/8640 Mb/s

Good sequence (DPRX of tunnel 1 completed first):

=C2=A0 0:5 <-> 1:10 (DP): consumed bandwidth 0/17280 Mb/s
=C2=A0 available bandwidth for new DP tunnel 36000/18720 Mb/s
=C2=A0 0:6 <-> 1:11 (DP): activating
=C2=A0 0:6 <-> 1:11 (DP): bandwidth reduced to 5400 Mb/s x4 =3D 17280 Mb/s

Five consecutive replugs:

=C2=A0 time =C2=A0 =C2=A0 =C2=A0tunnel 1 at tunnel 2 setup =C2=A0 avail. fo=
r t2 =C2=A0 t2 reduced to =C2=A0 result
=C2=A0 19:29:34 =C2=A0DPRX done (17280) =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A018720 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 5400 x4 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 OK
=C2=A0 19:30:25 =C2=A0DPRX timeout (25920) =C2=A0 =C2=A0 =C2=A0 =C2=A0 1008=
0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 2700 x4 =C2=A0 =C2=A0 =C2=A0 =C2=A0 sp=
lit
=C2=A0 19:31:03 =C2=A0DPRX timeout (25920) =C2=A0 =C2=A0 =C2=A0 =C2=A0 1008=
0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 2700 x4 =C2=A0 =C2=A0 =C2=A0 =C2=A0 sp=
lit
=C2=A0 19:31:26 =C2=A0DPRX done (17280) =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A018720 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 5400 x4 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 OK
=C2=A0 19:32:00 =C2=A0DPRX timeout (25920) =C2=A0 =C2=A0 =C2=A0 =C2=A0 1008=
0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 2700 x4 =C2=A0 =C2=A0 =C2=A0 =C2=A0 sp=
lit

Effect on i915 (drm.debug=3D0x116)
--------------------------------
Split case: the DP-4 sink reports MAX_LINK_RATE 0x0a instead of 0x14.

=C2=A0 DPCD DP-3 (TC3): 12 14 c4 01 01 00 01 00 02 02 06 00 00 00 04
=C2=A0 DPCD DP-4 (TC4): 12 0a c4 01 01 00 01 00 02 02 06 00 00 00 04

=C2=A0 pipe B (DP-3): link 4x540000, pipe bpp 30,
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0port sync: ma=
ster transcoder: <invalid>, slave transcoder bitmask =3D 0x0
=C2=A0 pipe C (DP-4): DP link limits ... max link 4x270000, pipe bpp 24,
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0port sync: ma=
ster transcoder: <invalid>, slave transcoder bitmask =3D 0x0

Good case: both tiles at 4x540000 and pipe bpp 30, and port sync is
enabled (pipe B slave bitmask 0x4, pipe C master transcoder B).

Workaround tested
-----------------
Capping the bandwidth a new DP tunnel may reserve, in tb_tunnel_one_dp()
right after tb_available_bandwidth(), to 17280 Mb/s (HBR2 x4) fixes it.
Tunnel 1 is then reduced to HBR2 x4 straight away, so it is accounted at
17280 Mb/s even while its DPRX read is pending, and tunnel 2 always gets
HBR2 x4:

=C2=A0 available bandwidth for new DP tunnel 17280/17280 Mb/s
=C2=A0 0:5 <-> 1:11 (DP): bandwidth reduced to 5400 Mb/s x4 =3D 17280 Mb/s
=C2=A0 available bandwidth for new DP tunnel 17280/17280 Mb/s
=C2=A0 0:6 <-> 1:10 (DP): bandwidth reduced to 5400 Mb/s x4 =3D 17280 Mb/s

This was correct on 5 out of 5 replugs. The cap is from the out-of-tree
patch at https://github.com/mdimura/thunderbolt-dpcap-dkms, which
describes the same race with two 4K monitors on a TB4 dock. It is only a
workaround, though. A real fix would be to wait for the pending DPRX read
before sizing the next tunnel, or to re-expand a reduced tunnel once the
real consumption of the others is known.

I can provide full logs, the EDIDs of both tiles, or test patches.

Thanks



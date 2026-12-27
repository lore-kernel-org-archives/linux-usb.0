Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798391595;
	b=v6fi1QOTdcffMRF0M6XYGmpMFegLosi4qccafyQgIzqObcoNOmHFa3vSYfEWJaxqeItf
	 Ua384jcgUbJT99g7u9P6dAu3S2GNdvzcNhQwqYqi1Hb4YbjN9eB+Fv+qmeGz+3m/tZH1o
	 YFqmw4J3nyDaKynRn5WeZXOZI36b1wqFk88vdKqOQZsamNPuhyQE3lavnzLpkt9/j7kRp
	 KK8rIfgvFia16ZPEZAmc/Fx/XZOlmIwmReeYGdOLvzoK6brYnriGVa3gm2ZHttYy9Vwrh
	 bNLlKrvqBzJdUCIwWA4oRslFUqlDjRlweei5GeVFJEwsY52zduwc5lD6NK9h5d1QO5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798391595;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=PmpLzRHMFYS8oWCpweEIgFRrR6fX/6DtpHqqLfmZGsI=;
	b=ZQrnXNfFs/F1Esm165KuMZk3qjkrk/CclJvKzefyXvpqmvlyKiHVYkOrvGMelB08ZWW1
	 FBYe3723KzKOBWrNBwrBIVjNDxGYpHgT7HUkFg/QPsm9HhYRYklotFxzUngaXkh8X83FA
	 gRGtTKu4w9J1XBsVQ5Ci+x0WiTSHi31OLgfmmJyygooP3g8Ldj7zwjsGzYCJ/KV7r31zZ
	 /kooRu9mKxwG8K6EIoHYRZ5gjXY2wt20ogu0s4oj5wX48ePQJDZS6/Xu2A7oM1VLCJ/cT
	 0uU/dQKIWrdjrVGt9l13m69waTGGAeSmeByAownPZbjcarxLUVizxvrMF122KvFOrjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aPGYIQIg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF3A1606A31A
	for <linux-usb@vger.kernel.org>; Sun, 27 Dec 2026 17:13:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aPGYIQIg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4EEEF1F000D9;
	Sun, 27 Dec 2026 17:13:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798391595;
	bh=PmpLzRHMFYS8oWCpweEIgFRrR6fX/6DtpHqqLfmZGsI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=aPGYIQIgU5VFMy0r04vOOyMr5Myq38KHHJT8ZtdzmfG4kWDHbn7SL/32d30AxXbmi
	 ask/HZ+zA1tbaHrZA1bn4Vz59iGu5SQJHX1dEzO739jneYitaXGbHRv0h5PMiE1p57
	 OqtQvQH25cPl7rvrvokdeoPEUJLlH4hw1umQPPFgS7QcCi5OgFuxOXIKSuCvhq4GbU
	 Zi795pctoC/rCLM+Agde0psLp7ASjDlBrgnhCaGlveAUWHTBkVLfd8Ub+/Fc1ldAFW
	 BmyKqsFJ3w3vHI+Pn2dob+z7kViKvGQsidmpP7tIe83lGD090lejvlUet/VOTw7WjZ
	 nxu3ushYfz+eg==
Message-ID: <sashiko-outbox-289689@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] usb: typec: ucsi: acpi: Add quirk for Lenovo Legion 5
 Pro 16IAH7H
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alexander Grec" <alex092lap@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261227170638.2888458-1-alex092lap@gmail.com>
References: <20261227170638.2888458-1-alex092lap@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Sun, 27 Dec 2026 17:13:14 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] usb: typec: ucsi: acpi: invalid Co-Authored-By AI trailer in
  commit message
- [Low] usb: typec: ucsi: acpi: Fixes trailer cites wrong commit
  c1b0bc2dabfa
--

commit 07bbf3a8e8b704e7284a003bc290f486719124f9
Author: Alexander Grec <alex092lap@gmail.com>

> usb: typec: ucsi: acpi: Add quirk for Lenovo Legion 5 Pro 16IAH7H
>
> On the Lenovo Legion 5 Pro 16IAH7H (82RF, BIOS J2CN61WW) the read
> function of the UCSI _DSM copies only MESSAGE_IN and CCI from the
> embedded controller to the mailbox. Nothing in the ACPI tables writes the
> VERSION field, so it reads zero, ucsi_register() returns -ENODEV and none
> of the three Type-C ports is registered.
>
> Reuse the zero version workaround of the Acer Nitro ANV15-41, which
> assumes UCSI 1.2. With it all three ports register, and the port with a
> USB PD charger reports the partner and a contract of 3.25 A. The firmware
> does not support GET_PDOS, so the voltages stay unknown.
>
> Match the product name, because the board name LNVNB161216 does not look
> specific to this model.
>
> Tested on this laptop with a 7.3.9 distribution kernel and the ucsi_acpi
> module of v7.3.9 with this change: unplugging and replugging the charger
> is reported, and a phone in each of the other two ports gets a USB PD
> contract and enumerates. Suspend and resume were not tested.
>
> Found, written and tested with an AI coding assistant (Claude), which read
> the ACPI tables with iasl.
>
> Fixes: c1b0bc2dabfa ("usb: typec: Add support for UCSI interface")

[Severity: Low]
Does c1b0bc2dabfa ("usb: typec: Add support for UCSI interface")
actually introduce this issue?

That commit only added the core UCSI library; ucsi_acpi.c and its
zero-version -ENODEV check were added in 8243edf44152 ("usb: typec: ucsi:
Add ACPI driver").  Since this adds a DMI quirk for laptop firmware, this
tag should either be dropped or pointed at that commit instead.

> Cc: stable@vger.kernel.org
> Co-Authored-By: Claude Opus 5.6 <noreply@anthropic.com>

[Severity: Low]
Co-Authored-By: is not a recognized kernel tag and fails checkpatch.pl.
Per Documentation/process/coding-assistants.rst, AI tools cannot certify
the DCO, so Co-developed-by: (which requires a matching Signed-off-by:)
is not valid either.

Since Claude usage is already disclosed in the commit message body, this
trailer should be removed.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261227170638.2888=
458-1-alex092lap@gmail.com?part=3D1

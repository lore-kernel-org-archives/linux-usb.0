Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797670591;
	b=kAfUuUZaMntlc9tRM4kczRqkLzS2/PcSmGMLCdVpE5xxC5SBn1qFFzNWoqYD4WREDtQu
	 HN0S8Com2ykIhtG9lpuMUwz/98auzQvNBv3oVW1Zu4QbbOqvqjIYcsm+s4IidMr6v4wan
	 +OVxgtlUBJEqAIPT6ooba2i4kb7nslsAAXkWCfdCWuDX2DcsqVj/1C2d039wOOk6+KRcv
	 bRvVEBcc7TkP3D+7tKeoFFRzmMHaVHiLsZzaAb8PDNVgaQswUghoIaOpkfn4WAwDyAHbi
	 w6R7RBCxOlz38cduoCW17v7I8MxXd/g1e21HWBhSQDMK2zlIlmEExuUUqn7P0JVrs8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797670591;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=W5hnVuIXUgeB8VCwLtGuyPHWkeKWTm+XZBeNrh7hXQs=;
	b=ugl1Hs8frWRxx8FokvIgv9JiM8xDGXvd3aM5R1t6RXHQVt9fiEW07ptK4t8PlN9wNOJu
	 lrC/HA2MmImahhUZNvqWcc7WOAree3fiIHkH0FhrcywbuEIhYeFaZOSDpzW1nX6OWTLel
	 pTPboibA9xk1ljPo3b+Lu++ZacwdFgkcXZvsdaq2dlL7aGc/ZwlkZQ8lyKpjoMVYRcINm
	 IYQmudrZai2mH0EerGHlcEDlQLSACxjC0ODvXZATioEaM8XrVlZ89CLrsL3eMZjpVCXRF
	 Q42cjuCtNgqbXh7syR0hQ5NvGq2q8UzO5eyOWi01CQ2zUO4g3WChUSEh9MdRm23qgUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PGjLunIr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 235AF606A32F
	for <linux-usb@vger.kernel.org>; Sat, 19 Dec 2026 08:56:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PGjLunIr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B48861F000D9;
	Sat, 19 Dec 2026 08:56:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797670590;
	bh=W5hnVuIXUgeB8VCwLtGuyPHWkeKWTm+XZBeNrh7hXQs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=PGjLunIrJld55k8dsvRpEQgDuR05sIGi1EhNFib+ewgsJoPrv17LVMGkzIVLB9j10
	 xQ6j9dPVwc+hhH9H+bJ4pGjeh0L37/07N7WsgZTu5StDxaY0OVZqZ9e6YvwL0hazET
	 18Oik1AyOVpfmtQ03tQEQcjaCme/7hCum2R/3uXD5mpHscBaqCDxzAc3hJJmN7sIM4
	 q7Snj3J76I9+Snvj+CKp0yqtsFf7nO+30vU7BuDdMEyLCbDlGqENGw58X5vbPdaOMF
	 tWVbuLitHPx4S3qe/11VxD327bFGOdU7QJ9Wqs5eSdNM1UynEv6R2WVjzpbEmDV1Pi
	 F6Mw7+gv4HXEw==
Message-ID: <sashiko-outbox-279243@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 1/2] usb: dwc3: meson: g12a: free otg irq before
 disabling clocks
Reply-To: sashiko-reviews@lists.linux.dev
To: "Haoran Wang" <wanghr2026@mail.zgclab.edu.cn>
Cc: linux-usb@vger.kernel.org, linux-amlogic@lists.infradead.org, neil.armstrong@linaro.org
In-Reply-To: <179767017350.10732.4839580406209202573@mail.zgclab.edu.cn>
References: <179767017329.10732.17414628640517495332@mail.zgclab.edu.cn>
 <179767017350.10732.4839580406209202573@mail.zgclab.edu.cn>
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
Date: Sat, 19 Dec 2026 08:56:30 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] usb: dwc3: meson: g12a: Fixes trailer cites wrong commit
  c99993376f72
--

commit 9dd332a61f84eee3e6574d6db189d43ad489e359
Author: Haoran Wang <wanghr2026@mail.zgclab.edu.cn>

> usb: dwc3: meson: g12a: free otg irq before disabling clocks
>
> The OTG ID interrupt handler reads the glue registers and must not run
> after remove() disables the clocks. As a devm-managed interrupt it stays
> enabled through the teardown, so free it first with devm_free_irq().
>
> Fixes: c99993376f72 ("usb: dwc3: Add Amlogic G12A DWC3 glue")
> Signed-off-by: Haoran Wang <wanghr2026@mail.zgclab.edu.cn>

[Severity: Low]
Commit c99993376f72 ("usb: dwc3: Add Amlogic G12A DWC3 glue") did not
register an OTG interrupt handler; dwc3_meson_g12a_irq_thread() and its
devm_request_threaded_irq() call were added later.  Should this instead
be:

  Fixes: f90db10779ad ("usb: dwc3: meson-g12a: Add support for IRQ based OT=
G switching")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/179767017329.10732.=
17414628640517495332@mail.zgclab.edu.cn?part=3D1

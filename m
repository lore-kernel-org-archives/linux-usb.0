Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798630959;
	b=l4MPdu8jEcN+MlwNycaZfRRyOGXZki6Jg5wH75SPqJTrKZ9SZGvS0XnLp8j8oSc32Uk6
	 NqVi59Bc8AXefgzLtqnjLba7d/DABXsD+D8dhS0h3uELL9eHRZfGQiu68p5rKpp+8thY0
	 ZhggmdxivS1pbFPwWHaPLKWsozTSfo4sayzzBMCuisfsaddtSaO5ZSYWblzk/+BO5nvqw
	 nFKAgdxeTp/B/s9NUCf1EfFwHDE/8IHo7R6F2D8NkHGaF+W97qcTTey50eUW4C4sdv2BK
	 kr4/luTqi1TD0ux9W4ogfOO+3lCw6Q9r3buGpeON1buVf4YMMOtd9499GcSpUmHSOXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798630959;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=1hucRLhL3y6pLnMDLP/lyNT3qL7TCyYaksCt1cNAHJk=;
	b=Fn+AS3WUCCAp/4/tCDaiGE8J/PSlKOjvYy9jD971yYTb5t4yIzp+HZ+xI1Nd1HXdwG6r
	 eRaFjt83ovo3kr6jAJw3L2Xx1kXRb7o7ujsosnLfSq5UYZYmhEbtlrCiiXdi0DUZRFs2S
	 mN9xs1MzMufnahY558ay8q5G6ibcZHFi+14DXm6lXX0Hntd4VyGplu9Aw6nFYfmew9T6G
	 6BcH2I5yZobdMC4134NPhZGWS7pfclDuBzaBw9xjxEtSQdcnsz0Wjo3uVkOR0B1W/1my2
	 SsVola7B/ZRFYhvVXg0GZf8MgQ1KENISdfs4Yu9lN+B/w+M9zB1UCrYO87vhnUgf5YA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L+MEOVRo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFE5E606A31F
	for <linux-usb@vger.kernel.org>; Wed, 30 Dec 2026 11:42:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L+MEOVRo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 22B6F1F000DA;
	Wed, 30 Dec 2026 11:42:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798630959;
	bh=1hucRLhL3y6pLnMDLP/lyNT3qL7TCyYaksCt1cNAHJk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=L+MEOVRoAQUiZaVd8LjFvFRU+9EglYWuUGoa8enxY0H1EuJF9nQGtI/f0aYTOLlM7
	 CQEOb09i1e6upu3CyyAaAKdsfgasQmLLiV+CxgiIwylMk80BcA4pj4SH6enKO9/Qse
	 N5p79/8psMmT7ujzbhvvrfGZr3J/j8mdSSClQglpFxaxt6D5USQ2s+fbGjIOZRPIip
	 YM0rQKs5xd2ugZ+tFsjU+z5Eo/vC4Latl/3xSPhIxGnwWvZxGR9FUIFymnrvGbrZ8w
	 gayrZyrtlfH2h6bg6UHVQDf8fu3xBy44QfLjmOUy1odsk+99uUzR04xptulw4bfPDW
	 1K+QQ9J8WxrpQ==
Message-ID: <sashiko-outbox-292762@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] usb: typec: ucsi: acpi: Assume UCSI 1.0 on HP OmniBook
 Ultra Flip 14
Reply-To: sashiko-reviews@lists.linux.dev
To: "Piotr Biernacki" <dorthonir@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261230113725.56815-1-dorthonir@gmail.com>
References: <20261230113725.56815-1-dorthonir@gmail.com>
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
Date: Wed, 30 Dec 2026 11:42:38 +0000

> The HP OmniBook Ultra Flip 14-fh0xxx (board 8CDE) has the same firmware
> defect as the HP ZBook 8 G2i 14: the UCSI VERSION field reads zero until
> the first command completes. ucsi_register() rejects a zero version with
> -ENODEV, so no Type-C ports are registered and /sys/class/typec stays
> empty.
>=20
> The _DSM READ function (2) is a stub. VERSION is copied from the EC only
> by the method that handles command responses, after which it reads 0x0100
> (UCSI 1.0). The mailbox is 48 bytes with 16-byte MESSAGE_IN and
> MESSAGE_OUT fields, the UCSI 1.x layout, and _DSM function 5 is not
> implemented.
>=20
> Use the existing HP operations for this board, which substitute UCSI 1.0
> only when VERSION reads zero.
>=20
> Tested on an HP OmniBook Ultra Flip 14-fh0xxx with BIOS W75 01.05.00,
> using a backport to the Ubuntu 7.0.0-56 kernel. VERSION reads zero when
> the driver is loaded, three connectors register, and the PD contract of
> the attached charger is reported.
>=20
> Fixes: c1b0bc2dabfa ("usb: typec: Add support for UCSI interface")
> Cc: stable@vger.kernel.org
> Signed-off-by: Piotr Biernacki <dorthonir@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230113725.5681=
5-1-dorthonir@gmail.com?part=3D1

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796350150;
	b=sD3ndTeySNkYxsSwBJ71o8nVSJwixHIPeY4sQB6UJu21PrRSqO6yiTW6stfNdzpo80yW
	 gnR4Wuc+CH+DGljgt0MiWoF5FC8PV3UZczdnFajz+FY7OCq8bkpUXi9PIKx/3y9RqI8Fg
	 rUhL+G0uIXVVLwWgzxd7LsHCUYPqBHRXd9dKr2+JkF8N8x/gr1CisPKWa2/azGd113S2R
	 xxGG/l/Dcmx4K0oFP+3DaecGFtse00po7ssvzY+6Cr4nXK8NOK2ZSGg/qkPYVgfkA/Pko
	 27UYSH6xSc0c9hiw7JQJ+OFVDa3P05x/toRLqTYMDr301GZHVjubmnCN3pI5b9nUpFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796350150;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=Dgcu4ASnRiWgqQRaoYnmTXUybLr9mwAYv0+mi7qHs6s=;
	b=xD19R1oy0XjNb6RLUIomvXqh1gF9HkFM+vn+2Vo3m5C+a4sx6YtydYBwhvF7IZwpKTm0
	 eAneT49zMF8/OheXKAg7NxAP6oVSjzPzR6+PLdX8cUU4fTSemcuiQ7awzSZ8QGtUr347f
	 jsA6H4nsTOWLAhG4AWrt+kHQ94kBPttnd0g79HQwWxTemOFS2q8ZSVq6l/r90oF2ymd1n
	 HoUfHc8BHJ+eJYtv7ODcH6A9dfJq2vIe51gK1md47MDOjRdlyn8lC6uGcsyq1MrMflfNz
	 gDGbOQF+GG514VQby0CScfB9+127MoMM2u8l59H/cBX34DslQ5jyN4YuUhaJPW45C6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KbqZDM+b;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F04F6606A322
	for <linux-usb@vger.kernel.org>; Fri,  4 Dec 2026 02:09:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KbqZDM+b
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 767771F000CE;
	Fri,  4 Dec 2026 02:09:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796350149;
	bh=Dgcu4ASnRiWgqQRaoYnmTXUybLr9mwAYv0+mi7qHs6s=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=KbqZDM+bEh+oX2fQiRNEoJGXl6+cGawWd5Oqlg+Vc5YgQBud9yLm0ckUS+LepxghY
	 rmgGGULoYmp4nyQ3QC6v5axFL8y5VA8hBV4UYe7fl5NXK+XiQZu+TjIxPzvJTtwdTj
	 1Eim4n5IWeqsxGn2v7r1tFRkmZO3Wo/Z66IRarf6yvj6h949tgAdrFRuafFkI377u1
	 aK4K/ettvLjZwn0SMYMqTo+M0GWjnlP15cNgvX0bRHwr5jjlTF+8OyN+UTRdMjlmYc
	 b3emC2xZ7KHFgneu+77QC4APq1fvfx0wnRBRupPlJW8ZasRVFSWyJR9EDGlN7q8zTj
	 sxES+iw9vtrQg==
Message-ID: <sashiko-outbox-248947@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] usb: uhci: fix CONFIG_HAS_IOPORT guard in uhci-hcd.h
Reply-To: sashiko-reviews@lists.linux.dev
To: "Pengpeng Hou" <hppiscas@163.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <179634977291.74470.11965497793381468974@163.com>
References: <179634977291.74470.11965497793381468974@163.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 02:09:09 +0000
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list

> In a UHCI build supporting both PCI and non-PCI host controllers, the
> register-access helper tests HAS_IOPORT instead of CONFIG_HAS_IOPORT.
> This prevents selection of the port-I/O path even for a PCI controller
> with an I/O base.
>=20
> Use the actual configuration symbol, as the companion code already does.
> Keep MMIO for the non-PCI case.
>=20
> The issue was found by our static-analysis tool and manually reviewed.
>=20
> Fixes: dc54ce3e603b ("usb: uhci: handle HAS_IOPORT dependencies")
> Signed-off-by: Pengpeng Hou <hppiscas@163.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/179634977291.74470.=
11965497793381468974@163.com?part=3D1

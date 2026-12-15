Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797347601;
	b=YY+tu/dRIO/tv3CBp17DEQ55btkI6R9MPNKO6bX8EgyqQcq6oaeaifYvqU61VrUIlWMO
	 48tWIhIAaLe+CGYDDZoKp9fZTvkrTkzpOudzMrSa+sPKyAcqoalwsR9fLk3O2nRNUJ+YB
	 uR7/xFJJsrymZMfsc9p4WkwvU0WDHY/ZOwlZcIhA7SnV8qHxP5edxlWfiaSnyi7VEiYz7
	 ZYo0z112XdnpZbnhdoOvjd3wkHinGuQZ0XVtwDotFT7yN+esXE24o+1F9H7ZELd3nWyt5
	 lHaMyTNI7f8Q8Rs8rIrCyKaI8o/28laid6QE4RvRcfLu+e6JH4dv/k7HrSXS26yZJIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797347601;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=pTVhjHzaVIdwFkNEnwxOO7IBEW7fFjrP63TZ6rjZiss=;
	b=GJLx35saLa2QI/wCpxQVkM83daKYkvDFJXqUpyH2PlRmGATRkwYCy+pKbypVYHMwph4J
	 p0UZ5VfzOfPrWjvlNvugyW7QmP9KlmttB1ZCSTY6EGY16mC8LFiIG8WHm/nB9yMA8d6WR
	 Q5UXXNRDj12qrHYcoYDpwaKMBoPRGTFaX+vSyhGFf6crl2/P6yVLG3cbfRF7RZbW8u+hk
	 MyL4Hv52zSm382XMMF6BT5XxHBrbG0+vYstb+yS0mk4xahkDDCl4QLQ6PFOVkcQrULc2b
	 hNz1gFMPfZ3ERQSVK+Gn73eELQJneZbvsvwunX4ukhYNIK9a+H3L7UxfXd17DbPW1Zg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k66pcc4k;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDF26606A31D
	for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 15:13:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k66pcc4k
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 97DDB1F00936;
	Tue, 15 Dec 2026 15:13:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797347601;
	bh=pTVhjHzaVIdwFkNEnwxOO7IBEW7fFjrP63TZ6rjZiss=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=k66pcc4kAzBxxNSPZjw4dxmzgRENGv3mT4ZFqnJ5hJIdliH5wHg7v0Pps48o8Szw4
	 14tfw8rVHqQCA4Rh1Dq8HgIVIOmXT36Bksd7VGYi2XP8ft3A16sSe/bv3VIvgbFtUP
	 PL56TdE0xde1ZbBlOokIurVcYTKzdWq2U10LoHq9OjCcGuOvABjXmdybfOqnRjlB1n
	 WLB22L/gzRG87RqfHKD2rpKDXqrfATl8vPLc7UI3a1+9DeKoylw073y+MYEvm5oiwh
	 n3sUxNSw4rvskPmtPwxwUcBqhLS7EPCKE1eo9/cjAeLRZvXC3mkDZUG4eu10r9GRcw
	 vc7jUvGUrSBpA==
Message-ID: <sashiko-outbox-270919@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 0/3] usb: dwc3: cascade USB role to role-aware PHYs
Reply-To: sashiko-reviews@lists.linux.dev
To: "Fabrice Gasnier" <fabrice.gasnier@foss.st.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261215-dwc3-phy-set-mode-ext-v2-v5-0-fbaf1679a0a3@foss.st.com>
References: <20261215-dwc3-phy-set-mode-ext-v2-v5-0-fbaf1679a0a3@foss.st.com>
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
Date: Tue, 15 Dec 2026 15:13:21 +0000

Sashiko has finished reviewing this 3-patch series:

- Patches 1 and 2: no issues found.
- Patch 3 ("usb: dwc3: cascade USB role to PHYs with phy_set_mod..."): 4
  potential issues (3 Medium, 1 Low)

A detailed review has been sent as a separate reply to patch 3.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-dwc3-phy-s=
et-mode-ext-v2-v5-0-fbaf1679a0a3@foss.st.com

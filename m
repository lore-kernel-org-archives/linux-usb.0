Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795959282;
	b=5eUM84Kc1Istz4Ww7NZLECKiSKaJVlM7W0I1Ubw79wnqSGRZe+KWWAyyq5WrkLkSOoNC
	 wPnaSgRbVHRY7H0XoT7ZpWef0RKVMv4zRxOnj9rfPVpzSUi5pIymltxG+tR2arUmIHXTz
	 T+jXQh8XR4wzmgLL9pgilRg0wvA+XOxt4P5WL/z2YVs9Aim+AHRvxrR46jxTustnD1Vjp
	 z9hcgd68VtiIqBbEI0yrLUl/dpi33WWlYlpLwOFB2utq6BxgHeZ9+8EBjFeWH8UOGJLap
	 1Lrz2GKNXSq/3awKBlCZgOgOto9lu+hmWlXl/h29wWS36dU7jd2b/svvFMkM6gLoq1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795959282;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=j/yrnccJhO/fZUuNyx4PGT9FjJxd+sd5FgU2HYeZthw=;
	b=nQVay01i0Rb7/acemN6XujaTJwHnhnVLKYKCPMakl1MC9eMg90VQ05iwsM4/7dTD/eV/
	 EUYw9ToQG5LTbVfFe28oI4kbpzJa+hvXPcYqLkXCau9rp1SShOVYDLgr9SSrucgKl+W41
	 I8w3lzl+KusaHDdb/8q8vM/WHZpwtBHt29bNAf0OLzBC49W4jisNeFSgpBBzgXilxQB4a
	 nehdP1KUb6/VaFP31ir3wXPZBIdELGNWs67LXHPX4v3u3R1vmKW+zEbAfxmii6Kgz1XXr
	 vGX8ovUK9rYEsOwKxClNBTPiYwevzVIUThaP19cAF2slH4u9d3mAsToTOzo/lZ6WxcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jlhiTFYn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74977606A323
	for <linux-usb@vger.kernel.org>; Sun, 29 Nov 2026 13:34:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jlhiTFYn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 01A631F000C1;
	Sun, 29 Nov 2026 13:34:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795959282;
	bh=j/yrnccJhO/fZUuNyx4PGT9FjJxd+sd5FgU2HYeZthw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=jlhiTFYnidj5PaiXfg2cAeGsGsqSRLejOp0MvFQrji7SQubKjxeJH/exTBiTY2gmm
	 vc3Q+krY+jIkvG5iEO/6/mw9TZO+0PP2QegIH9+RcYdwj2FRoYq3b9oMIkSSci87P9
	 N8YHSb8WqrYV+sM3Z+xw5D0LCO8YcWfgJPABpu4/CCa9vb7kSloeQz3OM/tm4HU9QA
	 XxYufO12q+S2qtC3sv90ca/2qYaszUNOcbsSV9WDXi/1vXMV+BzLeqYYBjoUJY08Zd
	 Gyi2pwxLzC5LTtSacfSdQ+iF1GdHDe3aLz6MNhCewvpzChzENvC1+q178RaXkGKXAq
	 ngRHkc1Q9SjGA==
Message-ID: <sashiko-outbox-239632@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] usb: gadget: configfs: free ext_prop data on
 property removal
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jaegyun Lee" <dreams200260@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261129132508.387095-1-dreams200260@gmail.com>
References: <20261129132508.387095-1-dreams200260@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 29 Nov 2026 13:34:41 +0000
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list

Sashiko has finished reviewing this 2-patch series:

- Patch 2: no issues found.
- Patch 1 ("usb: gadget: configfs: free ext_prop data on propert..."): 1
  related pre-existing bug noted

A detailed review has been sent as a separate reply to patch 1.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261129132508.3870=
95-1-dreams200260@gmail.com

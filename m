Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796309982;
	b=B9u6dB0CmYLyZoFESMKaHSaCqgRHrOTTYkpEo1hRpIU8Y6vfl0+VoBsLKWK4pxVc5omt
	 MdUgCRTFlNeLsDll0Qo+CztKbJ8N1B8IatO1yoC8VihHpQaYAh1vrt1JA07rU1SIxxMjG
	 0R7Vy3MZT273YrL/J/LzFUdGaXm+DQfevR2/w1wLVOBEdzvL3FQlnxh17woS9/yytMUnn
	 mv8tzuJ54R6dcgcr+cdctG3Tc6sTqD8if2DzquQWw91X/v85bqIRcyFNKdoUyFVxgeOxt
	 xMRAn5E4OPC8R9OViwvbdF7Vi4OyRwyDBajgRjjt7tOMc46XNsQl2Au077kyDBqSegg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796309982;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=URMDTbVGy6vHotAzJVjpYdWBYRVgYLOtKhQSvm9XZss=;
	b=ZawPAyhz8MsGfZVZZB7wRFVeesX0vUAzUOCdbqsKZypt+/33Q6rk+c1xrJkWAUwFWOTE
	 ewXTEa85qcj3CfXTi/t/szKE8+b/Mym5Mrx0FO8cfWlGYeO27jnR3K4a8qetTu2yrmykd
	 7CtSE7m98ECritZaUiugcdd+8hicbVYiOhTn692Sh6ZCHQ4IE8fPmj67C2CTItLbqQJ3u
	 uP+hr28TtZMgMXvTgiqUXVnCuIOkysOzqQ8c81Hk2wnWIRae6wWDPhBihIIZzo7NEt8UQ
	 /Jz6CldioaTzE91P+MDk+H4W4+YQEnlOl0ir6cU+xkRbkj6M56Lyvu05m4FBilvwcFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DNxTcvH+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0ED460A380B
	for <linux-usb@vger.kernel.org>; Thu,  3 Dec 2026 14:59:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DNxTcvH+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7805B1F00A17;
	Thu,  3 Dec 2026 14:59:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796309981;
	bh=URMDTbVGy6vHotAzJVjpYdWBYRVgYLOtKhQSvm9XZss=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=DNxTcvH+Cii7jec40zoNw17sRTtwO1pxtPxF/xdCPc6i7boa803oFcgApE0U2H68G
	 xpqZSreQCORUb5pf1OzN23WQ6G+ivBHFqALec4JojUiLFkNf4xxQbMwk6fi5oO4+zP
	 V76UOWIfFO8sdmHQBCJh2GF5T8DNp8PYoht2n6d1kaVDH4Gm3Hpuo0hudHmc2H4e97
	 WgcWBwJerFo7D76EQ/gzCZ7DDxcU6plGesbolQ4CPmvziG9QqhCa2GFpUwGogk2DPn
	 DyqxqR+pGa47hxQ390MerRCaUc+c9mATs1993eiAaaO/UtgwMJbM7c3F5K09OitGKC
	 NuRstZoKIw6zg==
Message-ID: <sashiko-outbox-248042@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 00/12] usb: xhci: rework xHCI Port macros
Reply-To: sashiko-reviews@lists.linux.dev
To: "Niklas Neronin" <niklas.neronin@linux.intel.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261203144244.1680587-1-niklas.neronin@linux.intel.com>
References: <20261203144244.1680587-1-niklas.neronin@linux.intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Thu, 03 Dec 2026 14:59:41 +0000
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list

Sashiko has finished reviewing this 12-patch series:

- Patches 1, 2, 4, and 6-11: no issues found.
- Patch 3 ("usb: xhci: rework Port Link State macros"): 1 potential
  issue (1 Low)
- Patch 5 ("usb: xhci: rework USB3 PORTPMSC macros"): 1 potential issue
  (1 Low)
- Patch 12 ("usb: xhci: rename PORTSC field macros to xHCI spec a..."):
  1 potential issue (1 Low)

Detailed reviews have been sent as separate replies to patches 3, 5, and
12.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261203144244.1680=
587-1-niklas.neronin@linux.intel.com

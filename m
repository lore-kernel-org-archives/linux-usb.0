Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795937389;
	b=OFTOYX/cizRLMPIs385WFrvmgBh47fJTgrZbRvSEoFBe0i+vah99uKxpJWZuJkZ6onDD
	 DeuWoT2AKNQ22cy74VRfP8Hqx3ZggchGbu5ea8FS8gtqsMPVDXUDX5P7E3rAhBOkHPpwj
	 XYATowwRkqNqLOs45ZTVAuA7+f5OS3ccReUzAUujYo5WJltBXWM2RVQ2OvbdDr8BSqTZE
	 gqiWoiFruIdj+QyKoUO4XtXhR11h1v5jHOnfIRov6vUW79pq02cpTdhm1+YQx/Hf7RCzp
	 GSfFXRB6JBnaJkNqB6VysKcqtO1s0OBfhVS4vq3T1vkgojvudSYwtnNgSYS09zT8OXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795937389;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=4UrX2DrB4YHoGAqsr7wDOCxUGQvERR8g60VuwLVNNqQ=;
	b=4hSD3mO/Zg/hoX7tJE/6k+ottI4rynfnr50EY6+gRZE2LodloVAE6gAqGD1Z0f3YOIDt
	 vs3nnEsKYNpsvuKWr5UDXni8nNBtACW1aF4kcm6A7CDGJ/3yhmkk+TXxH8RRxXpxexA4H
	 7WlX1LVY8pDSOYRBrHb+jDa37CleOmDGp9TurVDetOF9Kl4Nrzssc57WzcCTmkfMirkVN
	 xjDRn4A4ho67bafyEj63VxuDAD5qtgzHYZiN+I9YcumGT5NzWBvu/Iu4779yflDgUhkbG
	 RiVh4MHjJliGEaEUueqoT9TjrUU8gInuM03bGp0YNfizms6t9gFvDKJmshZFyDzX91g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e0KGL1IR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B911606A31C
	for <linux-usb@vger.kernel.org>; Sun, 29 Nov 2026 07:29:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e0KGL1IR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E8C2F1F00896;
	Sun, 29 Nov 2026 07:29:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795937389;
	bh=4UrX2DrB4YHoGAqsr7wDOCxUGQvERR8g60VuwLVNNqQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=e0KGL1IR2NmRTqDF1QXTG56IglmLeuh/zRH+Y2liJHNWOJV0ZnGFSE/y7Ed+gNpVj
	 tf+mJhnkGz0xJ0+nbFpuf+pj8mO+iHl73WerdFrdIl3sD1Eb92edZqb0jf7J4P9D7q
	 FA+/TOIjJIjcpURg4C/ekiT6+iC0G8XakpnNxfJHSXVXzQQkKPngje25jq735BZDBL
	 /hdCXjoTAvJzMaf+P0qJ9E869qS9Jvj0ZQz7JyDXjtbUDNNqs65yq1bHHz+Ryx0smi
	 dg8datY04PCKXw47NRG1KGKvVkxwZTVWjmfjXnnwD0kMZlmK2zdMfOiDpiiEVosoLd
	 zvLyOjG3nhF5Q==
Message-ID: <sashiko-outbox-239366@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] usb: xhci: Fix runtime PM usage count leak in port
 bandwidth debugfs
Reply-To: sashiko-reviews@lists.linux.dev
To: "Arina Kharlamova" <arina.kharlamova@mbzuai.ac.ae>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261129-s2p-c11-v1-1-104ac0679b2d@mbzuai.ac.ae>
References: <20261129-s2p-c11-v1-1-104ac0679b2d@mbzuai.ac.ae>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 29 Nov 2026 07:29:48 +0000
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list

> From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
>=20
> xhci_port_bw_show() returns when pm_runtime_get_sync() fails without
> dropping the usage count that pm_runtime_get_sync() always takes, so
> each failed read of the debugfs file leaks one count.
>=20
> Use pm_runtime_resume_and_get(), which drops the count on failure.
>=20
> Fixes: 59d50e53e070 ("usb: xhci: Add debugfs support for xHCI port bandwi=
dth")
> Signed-off-by: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261129-s2p-c11-v1=
-1-104ac0679b2d@mbzuai.ac.ae?part=3D1

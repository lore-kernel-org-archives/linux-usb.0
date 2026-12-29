Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798554846;
	b=DqXwl4Xv5xs3zZQmwklHCkFt3CiZXUJCkPEWeN4iNuRyIN8jUX5asqe8i4gfXpIEbOzC
	 xKoSUeeSPtxrynrnPHpyIUQiltDC/u3Ghal55yL7HDqWda5zNBCPXZf7XAPhzFLa1N3+m
	 dEQmGyj0hnbw6ZbDQNGoIAhm3tA8e3VPr3PgY/MzkuqidBB1V8XYaqxT6ZbShGdVBOIgy
	 Yeb84QFFAQ8/4F/OXaZHsv+5HSj00DHc6L5IZKfuaCr6zbhRJppe5v2ISZJX8o5l0V73V
	 Opmlfg0jajv5HPGWbel+1UFK6zTsP4dpb2uAM0+W6bTaooR/0lkvugfEB8tKvKCvghg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798554846;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=HdaUv6rWzQOqHU9y7nRp+Qq6JGqTycUGIA9CyzVOL8A=;
	b=yklB7CnPhRjYvoihWhz5f7qUOhQHhK2lkWlhgFQ20ozrlOYJHMG6h7YPqvHMGk2bqcwr
	 Ur8NRSU5eVdxzGjgkhspnIpNwEM3gO3mJgqA3IeoiqTc7fSMcX0VrcbsEaOc/CgxfHKyi
	 q4twlMx45zsi8INOTIWQMW8q9XMWiTDj3znedHehl1WsHaqdjsFmVUY0Y/hgZOfaz41Pj
	 CVr9bAvAFwO8wDvKOqtHB35nFfpE1HgAgiJyG53B0DcP+6rCSlDGDv21iXZvFsY56Glgr
	 nVasizM2rLL1KhmkGA60YiJMKt3USSjl/Bnkh97GbDTdE32ExUBWLpE+eBJp85iZYXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ShL38rlY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C52FC606A31F
	for <linux-usb@vger.kernel.org>; Tue, 29 Dec 2026 14:34:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ShL38rlY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5B9261F000D9;
	Tue, 29 Dec 2026 14:34:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798554846;
	bh=HdaUv6rWzQOqHU9y7nRp+Qq6JGqTycUGIA9CyzVOL8A=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ShL38rlY3h7yxJIYwgaXRM0fUi7QTyJZCDyZG6WEZKmx5uzvb21wZ60rcTXqToT9L
	 zcMAaN06PUcr/0ynd2ZDMGq+gLdV8o1rjqrtuT7X/3jg2oYVB1AYY+WjGTDWt7It1G
	 DCh2fntNV3+zkjd9wWz2ul8H4hD/Wq6vvqZdM4BYnXK7BmhWkqfq+g9clZzJRlhSkK
	 ce3Na6LuM8vyWdsloIJNa1390hj/xhbz5JRaLEtvZZPQMVOEqRwiPspVQdBuPFodzJ
	 siQMJWmUCI0Fao1kqc5URilgzut3wW9fY/haOZs1yvuaOJpHDNoW/rWDNuy82MnVRG
	 6gEhFCHOAWejQ==
Message-ID: <sashiko-outbox-291649@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] usb: xhci-mtk: re-enable host on suspend failure
Reply-To: sashiko-reviews@lists.linux.dev
To: "Fei Shao" <fshao@chromium.org>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261229-b4-xhci-mtk-rollback-port-power-v1-1-5e2dd1d8af9b@chromium.org>
References: <20261229-b4-xhci-mtk-rollback-port-power-v1-1-5e2dd1d8af9b@chromium.org>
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
Date: Tue, 29 Dec 2026 14:34:05 +0000

> If xhci_mtk_host_disable() fails, it returns an error without unwinding
> the host controller and port power-down. Because xhci_mtk_suspend()
> aborts on that error, the PM core skips xhci_mtk_resume() and leaves
> them powered down, causing subsequent xHCI commands to time out and
> attached USB devices to be lost.
>=20
> Explicitly call xhci_mtk_host_enable() in the suspend error path to
> restore the host state before restarting root-hub polling, and skip
> restarting polling if re-enabling fails.
>=20
> Fixes: 82dad9fb68fb ("usb: xhci-mtk: check return value in suspend/resume=
 hooks")
> Cc: stable@vger.kernel.org
> Signed-off-by: Fei Shao <fshao@chromium.org>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229-b4-xhci-mt=
k-rollback-port-power-v1-1-5e2dd1d8af9b@chromium.org?part=3D1

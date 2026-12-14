Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797234583;
	b=1Wou3jtpQ1eoExOES6mCPZFEs+b5Fn08YtugxgZkNUUEZKwYoGSAKG1FCU/n9AFB8SV7
	 EuFDU9Nr43hSbJYC3L365XJwVIpoTorrYD0CToHi+Y3v5lgaBTwyDYK6ZiE1iAi8O/OwK
	 XGLw6yPPCURnaCDqn1kJ6tKMF2+zUOoWEeJd0Z1aRKunHLqnDkt18rtHgl5SaE9cXxwA4
	 qWtKYZy3bUAjq3pNb2yhwidbIXVWxopyEqjwxa96K31QGWcyvy3cLBxore0ufK9+SxJef
	 TaInjBAG/ocyIkozq3mtgQvCCyZ6F9LDt4WpuWZ0Nm7HfbfMYCwKjOKWrl3PYgK4N9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797234583;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Usb/QXKa0Hzf0ElvfQ8tDa/SHcVFbNCSQls766Bi39o=;
	b=kFOeCle+TgbVD4h44wG1YRpTSz0HlQ7vAujJ4gj1S7g40lMU4oM/30CAUzQIghVhgwxN
	 IgGfLVwn7CnkKtygm8vS2VzWtWBB9cS8oTq3GMcl/G2lcajH0Ps+gir813M2v1Guq5xtl
	 VVFkUBVb6Rysg43+LdYkdX8HDOxMzgvmcf6oDigyoAQaTIOn4fn8zSET+U3RuUm9zqM1Q
	 G1wKiY4ne8LjHPAt8BkQwcyub0VzhaPIrj3tBuGWidjyuSdJtlr6CfbDzPaD7VkwWEQ9B
	 14MSJ5sL/G2Lo97+AePeI5odgUGLrujIk/KuRcZLHU7mRBT88gqxmw2yVkmjlumrQLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L0G9CEpi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21300606A31D
	for <linux-usb@vger.kernel.org>; Mon, 14 Dec 2026 07:49:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L0G9CEpi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B75FB1F01563;
	Mon, 14 Dec 2026 07:49:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797234582;
	bh=Usb/QXKa0Hzf0ElvfQ8tDa/SHcVFbNCSQls766Bi39o=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=L0G9CEpi60nIV9ZOWbCL53uHJyHtr4qpllDKfdUBxj9IEyt2nqRCyScZ+xFvwfA1k
	 WO6vBczTE0rj5mJn6omcu4VYsxQ0ceQnyAiUwxIMa9DDRppSG9+BeYkT2QWRIJEPhO
	 QyA4Ak7dpVxwqwC6NiZ9UsRNR71XZFiVu83B7htSTFI4QUeNOFhAQS3QoZ84kG2y3m
	 Pm6rzgtijIsiIjVKsQbXeZYCObs/Pnt3iHWaKiHd7JZCugLHThi+6L6R6bHDsi3Wth
	 yf+JvommmJLpnIou7jkKufp/aZNoKjDhVyKY+XPnZGywYk7O+BgZdzRphcgCuZD27s
	 rje4Uug1GroQw==
Message-ID: <sashiko-outbox-268031@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] usb: gadget: udc: renesas_usb3: free IRQ before EP0
 and PRD cleanup
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lingfei Cheng" <chenglingfei@foxmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <tencent_68263C1571353F31903860E03AB0A233D808@qq.com>
References: <tencent_E871791CE3147F7820FDC18474844511B009@qq.com>
 <sashiko-outbox-265588@kernel.org>
 <tencent_68263C1571353F31903860E03AB0A233D808@qq.com>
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
Date: Mon, 14 Dec 2026 07:49:41 +0000

> renesas_usb3_remove() frees the DMA PRDs and the internal EP0 request
> before devres releases the primary IRQ. An IRQ handler that was already
> running when the gadget was unregistered can still access the freed
> request. The probe error paths have the same ordering problem, including
> when renesas_usb3_dma_alloc_prd() frees PRDs after a partial allocation
> failure.
>=20
> KASAN reported the following during an instrumented bind/unbind test:
>=20
>   BUG: KASAN: slab-use-after-free in usb3_read_pipe+0x3b/0x240 [renesas_u=
sb3]
>   Read of size 4
>   Call Trace:
>    usb3_read_pipe
>    usb3_p0_xfer
>    renesas_usb3_ep_queue
> [ ... ]
>=20
> Fixes: 746bfe63bba3 ("usb: gadget: renesas_usb3: add support for Renesas =
USB3.0 peripheral controller")
> Cc: stable@vger.kernel.org
> Reported-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> Signed-off-by: Lingfei Cheng <chenglingfei@foxmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/tencent_68263C15713=
53F31903860E03AB0A233D808@qq.com?part=3D1

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796286680;
	b=5dh/qTFs7fi3EbFUaO1/qghRO7nwILdEixs+rfPnJgaB5OMrdQNXtd3biQBHD+ViZvR0
	 JS2+hCS0MC1+Ym8WqYOFYwP4CozpbcTzRHqI7axK3lpx1t/WNLCUO4hrWjUPDwKJe40ei
	 0PEFsp9uu1xNgQu0fJXMYqZIQUZ07aQtSDQjZmrjCN/dEBdYOMfdA+sqrJgyMF63diiWr
	 ZFAfVKVDyTpeGgMGgC0iyd6zYMQkTUrcmlg+iQpWycMcJJ/kxnl/PtjT6WSyA7AdxJXUF
	 N2kUjIERRibixdbZcIfygZrFDFFntOhJmf5TqcfXyvx3s0ZYlGe3tWpS7SGPgoTCVeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796286680;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=JAW2WaKBY72PlCXXY4pgo4AlPGwacdhqkXYTK+Gvi8k=;
	b=yCd0yWxBg2rIe5wwnHKJ2FEwmjscCXbRtgYlRouE1+l9H83Hzgo616qdWV5zYETxY0gX
	 R8ns47BE8nHxKKB3xTdtmer6tQLXt6Cny8Qm2+qf/TI00SkmxXqXGvo91V1HtqL8Hj8ZR
	 Bvc1v0EIJXANGmVT06ZwKGR5a0i/nXiBVguoGcMceKEpDCvbDOzXVghqa0YWCJ9SIbjTA
	 mqXNxdHdq1VHWyX0J7MXM4O2PLN40ygiQdO05srK5/KxthVOl6eFpowVPQq+8kuS/J7Oq
	 lgzgdyygXuDUdjXR9NfLUwK3VWMErvMVvfjQeBjr85Hh0MQqyC8EBHx5HZDezqMz+YQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RoEoUAvS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1589606A322
	for <linux-usb@vger.kernel.org>; Thu,  3 Dec 2026 08:31:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RoEoUAvS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BBE5D1F000C1;
	Thu,  3 Dec 2026 08:31:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796286679;
	bh=JAW2WaKBY72PlCXXY4pgo4AlPGwacdhqkXYTK+Gvi8k=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=RoEoUAvSPbUnesOK6wQdClxOPCyhIsIYVMc1hNfO5ahRx+2v0F+0KgN48UnOsZb8s
	 jepqM8MJEA99441lcgPrOhy62CgLFx8oH9FxJqS98JwmOGAJ8u1m715JCMdSe/2818
	 Y85WL57fXfS1Y387lT2xH5Trc47CPC7kco29oj1XJZ3WED3FnFru4DiVPjLXFiQFi1
	 gPNgRcIaVcux2+GOKydNF40fGKYR35qqVI70Yb9Qnt7DXz7FRajUbXBvqO94ry3PpG
	 LQfVVwlHKgX80Qq6OxvgcsC7Bf8krsG/SKq6/c0x2pMqVZ2ajloMRlq7wjPRnQacgA
	 2oXmxgESCT11w==
Message-ID: <sashiko-outbox-247357@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 0/3] usb: gadget: remove legacy g_target and its f_tcm
 hooks
Reply-To: sashiko-reviews@lists.linux.dev
To: "Slawomir Stepien" <sst@poczta.fm>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261203081505.1336691-1-sst@poczta.fm>
References: <20261203081505.1336691-1-sst@poczta.fm>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Thu, 03 Dec 2026 08:31:19 +0000
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list

Sashiko has reviewed this 3-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261203081505.1336=
691-1-sst@poczta.fm

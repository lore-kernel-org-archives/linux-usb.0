Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796760282;
	b=pCX3ZtEp+pzRPJHD+6XuFu4KgkfwgsooA8JS3KYS9lF/D7dAhtlKHo5BbCB3qmuwNkPu
	 hvsfp83BlmdTIlJBSz1sXWBOMycb08xk7AZ0YEWdF4clOMqlnyG5fJpEsWca/8tbNqdYh
	 bJo4BABfQZlOBaFeBcxfeUPYEY5zp8S0WpKEhU05F2XYYo5p731FlPlZqn4Ny7G1YrF7t
	 uapuD3XAVXATZWw4jYqC4U46ejxH2ysXFCGgbhN4VLfopFGlnZ3BCpAPKAjyb5n8IHVf6
	 FtWF0YLLGHV7X4km918icXiyCCMrJr0Wq1nOneLGp3LPwyS2HbMof8qASvxjaawL0qQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796760282;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=YBtcwc4xK5ztB78cROVrJoVNGu/4rlP5Aup932hNTnQ=;
	b=BOHKi6E5hf2fNH9W2rFU0NdtKfps/oNyPXp678UHOY160BF6k9ILbROmfnN0pyIsk8M+
	 l9NmI9mLMVSkXfnv4CNGTZ3/irbWHhzmCia3Q3U8OR35tujbox018VnyvhByP/ZLtgaNd
	 05xl7/VfmmqR7DstcQxDRYTWfOMoCt9OVD3xdGYONi0cvQku9Mc3+d98T9spQ8Emx7WId
	 MZU9wtsXR39geL1twPKobLJUxez47IujzLutIUmlE0DMks8+LMu8YXabeYPaGVQpvHoXs
	 PWwO22dtUY7LcpkFSZAVeQDnu+QilAhvjzHRy5GUHiwfH8p+lCpDmiinfnXWlsK+hgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="NBdziF/h";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98FF8606A31D
	for <linux-usb@vger.kernel.org>; Tue,  8 Dec 2026 20:04:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NBdziF/h
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 10E031F00A10;
	Tue,  8 Dec 2026 20:04:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796760282;
	bh=YBtcwc4xK5ztB78cROVrJoVNGu/4rlP5Aup932hNTnQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=NBdziF/h1oPyJK13jQ7NSq4gMF0s2vvtt3E2kRdGQDVx4iMew/hT1asx1qiKQV/8z
	 fMgZFvaj/EQoCZLgGmQFU6KbDuw19eMRZqV+7k4f9kLfHx6WkLqy0igeSUa6Jq/rqZ
	 Lb4ABccNX5TsAHvLhqiTxbzNK8r6I1z9THvyy/fE65hLXD/GUyohLefYVBs8+bzBVY
	 5ehQq9pfrjmxwsx5IwoQ+BEdeFwWIJTGlr2h+gXkNnYer9whHWBxlwIL4PlqblS6WG
	 QcnRl6y2I/PcUsmvl+WafWe6K7Hi71KZgeUatSDtjFN0HkXPr/zkh0QmLhOS0u3orL
	 ZYmI50T5zT2+Q==
Message-ID: <sashiko-outbox-257381@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 0/2] USB: sisusbvga: avoid prolonged initialization
 on failure
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ayush Yaduvanshi" <ayush37735@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261208193549.463204-1-ayush37735@gmail.com>
References: <20261208165550.446651-1-ayush37735@gmail.com>
 <20261208193549.463204-1-ayush37735@gmail.com>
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
Date: Tue, 08 Dec 2026 20:04:41 +0000

Sashiko has finished reviewing this 2-patch series:

- Patch 1: no issues found.
- Patch 2 ("USB: sisusbvga: fail probe on early init error and d..."): 2
  potential issues (2 Medium)

A detailed review has been sent as a separate reply to patch 2.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208193549.4632=
04-1-ayush37735@gmail.com

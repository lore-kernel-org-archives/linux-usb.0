Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797412795;
	b=UXAI4E4xnCA5/0Z8/+6TeuIRPhLGPWeeix6OP+2mvnrGgcquFtywNXGYgBJ5qzApoAvG
	 6onaAIYZBGWOX8w4itcRmgEWb/E1Ao8aABzAUwfrZirpnemulOZJU31bOfbwbICv29tkg
	 +CcCvQ2zF8O3bTuOuicft5QVZXpDR6FKGJLb6DRNe6a7bfOrpZlXq7i2okKZs/ObrNP6V
	 6ZVCcc+EUVHd6c8Jj+mo5/XuYjGrgVvwvmSsXGtSEfWuNm3/WLEtFlxsFc9TsS8A3xGfd
	 zJjJlg+/bw4Zy0GIBCLg3br2cISbSeL2JqxbB1WeoKIjPT5hYesLc3L1yLgUCDexB/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797412795;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=hBidYXoX8DGFGLStXoo+iGj0jURfW9X7gnvvPijC/3U=;
	b=22YqYd30f3oW3afZpTAnVPiKLAFYqgvJsHREvszuNmYjigvD/SlE2SGWKK0gNL26M3BW
	 u9jBTD3URHY33j1IfC+QwozMMdXOrtutJ50kvDdGO6q1vPDF4E6YhBpq943dawRh2n2Uo
	 cRwBKnRy4QcpuDpCMg4VAnzLDYeV0zFgkD9DDMx6TCn5Xobtqze9kxDBvlpxtZ3JPFZD7
	 7uuY84XVsoid226adq26B8wnSZfOX5S7aRQptbOFq1lwEGUXYojgcoA49Oo6SgICYwEXg
	 VWqgEgdIWTd++g31sRjxLD4mS3yOQZVUz2X/yyyXE3eba/k77tFXQB/QxklaN4C9yzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DFCOUQS8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6800D606A31F
	for <linux-usb@vger.kernel.org>; Wed, 16 Dec 2026 09:19:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DFCOUQS8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D45111F01562;
	Wed, 16 Dec 2026 09:19:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797412794;
	bh=hBidYXoX8DGFGLStXoo+iGj0jURfW9X7gnvvPijC/3U=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=DFCOUQS8itFPn6Q//8d3Ej5Au+9/hYtXffG9ynrS5Rtchdgm/a2Vin3L8gx8+Jr+A
	 WpU+SEhiK2A97SFJCXrKZec2ZsZd7mY79oSgqosKFcGX7UsqwwbTrv3T4Z1uDhVOph
	 6Q/NoZT4T4F+5u1+c/yHGbb/rT7NmNuGbYdeUCCzPyISLT+n5xvM3Ibjg0wjc9iLan
	 kDWvNFMZoAuA1KxPiTR0HkvhrnqKJ9950ShEUNpRGid9nDM94jRBuA8BSo7Ukjr2Ol
	 qwG7eSlg4unB31hcJweYfl+b6Mc6+Ua6gRLIe08x9b03ccNFmizKoxMCrjDaN6c+Ip
	 sWavwyDxZ62ZQ==
Message-ID: <sashiko-outbox-272637@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 0/7] USB: serial: mxuport: improve tty operation
 support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Crescent Hsieh" <crescentcy.hsieh@moxa.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261216170013.11132-1-crescentcy.hsieh@moxa.com>
References: <20261216170013.11132-1-crescentcy.hsieh@moxa.com>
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
Date: Wed, 16 Dec 2026 09:19:54 +0000

Sashiko has finished reviewing this 7-patch series:

- Patches 1 and 5: no issues found.
- Patch 2 ("USB: serial: mxuport: initialize modem status on open"): 1
  potential issue (1 Medium)
- Patch 3 ("USB: serial: add stop and start callbacks"): 2 potential
  issues (1 High, 1 Low)
- Patch 4 ("USB: serial: mxuport: handle output flow control"): 6
  potential issues (1 High, 5 Medium)
- Patch 6 ("USB: serial: mxuport: purge the transmit buffer on o..."): 2
  potential issues (2 Medium)
- Patch 7 ("USB: serial: mxuport: wait for UART transmit completion"): 5
  potential issues (4 Medium, 1 Low)

Detailed reviews have been sent as separate replies to patches 2-4, 6,
and 7.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216170013.1113=
2-1-crescentcy.hsieh@moxa.com

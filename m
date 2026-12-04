Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796353850;
	b=2evNhNCbGryBKfNcASfiw6DKhd5wWKMhV3uQVEO9bbZi8gLSFjs84qhzOkoFmYpTZwRq
	 FD31bkIzTuV4AwgIF6/DFEeUmTmxE5FC4YXg9Zv/n1rlxN2WkPztzv/kJYjh5+zneFCvU
	 nrlED1nR/egbKRTRjzU7v97LPFx8OntDskg3dmwJSgmauj8ovmFjaT1kfgLsn3R4MZN5X
	 4X1IPze7jzPH8WCHOhK1Bie9qKP5YFl/FoyKpmsTbarjobcNIMuhA6JNXIxzPhJ1o07tZ
	 819IVBqKjL3kvL0C6Bi3qzHIsFAHirm0P9c3uMUp8aU8jkeqA8gtk196lf/0IXT2LnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796353850;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=ERn91j8NNBMHRoLBIcjQn1tPHZhpY/OXBoWUe9qv2yc=;
	b=jxqZlf44/9Sy2WK0gOOSaBrUVK898G1ABa/qRsMgy0Q/LW0F1JiOPf47vdTGzjivqQVr
	 lKvKe4dS2/Uo9aMlpO+sZyb0D+Hf43LZ2alRA39Eth4lo+l57J3xfDFC4lRH2BAZNG/cS
	 E9KPN4uqT2T/sOXGSwm0qkJZkNH1LAPiTVIMDP/2ALytYRn7IP3kaIci6X3VT9vg2K0U3
	 u/bo+SYre2wMEIK/jNuGvjuVjXFhxrhoi8nu7Zj3tDJaVg59hMnEaj3nPeWMFap/7UA5I
	 JVwf7j60jzwKzpH+MpUX/AR7XwaHyQfArfEYyz9UmmLZ+k9stDZ7IEsylCgiqyGbm2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fsWIhA64;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5AEB606A335
	for <linux-usb@vger.kernel.org>; Fri,  4 Dec 2026 03:10:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fsWIhA64
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1ABE41F000C2;
	Fri,  4 Dec 2026 03:10:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796353850;
	bh=ERn91j8NNBMHRoLBIcjQn1tPHZhpY/OXBoWUe9qv2yc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=fsWIhA649fxRCS1MY1wc2fY+nvoqW77omOzHPiIV0YHLkWkFHZF692Vlo1MpcS7IN
	 GgT7OpCf7SIq7k68gwDuIt2sjSJz7oMGcPptqjB6Ng2NCeh9Ed6NS2RvdaZCTETqgz
	 hqr1U1QuhuLQg+1WFD2bL6KVYD7ti65Ja0bDIWLZu28ZaYTwZE5evMVLwozYt2IrAM
	 E8Rr/rGpI3rh8X1QmY/ZyA/lkooBQ1Gu6ihFdji6l8yWvoQiQAZheJj7NyxfrqBHXq
	 Q8fT1Pdyg7xvh53rX/BIwH1rhuV/XkB+wB6LiV32HksG2JQx+fSoyWw1M9g4gJbkgA
	 LEqmi02ds7qLw==
Message-ID: <sashiko-outbox-249024@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 0/4] usb: of: Fix root-hub raw port lookups and graph
 handling
Reply-To: sashiko-reviews@lists.linux.dev
To: "Chen-Yu Tsai" <wenst@chromium.org>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261204025243.807657-1-wenst@chromium.org>
References: <20261204025243.807657-1-wenst@chromium.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 03:10:49 +0000
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list

Sashiko has finished reviewing this 4-patch series:

- Patches 1, 3, and 4: no issues found.
- Patch 2 ("usb: of: Use raw port numbers for root hub OF lookups"): 1
  potential issue (1 Medium)

A detailed review has been sent as a separate reply to patch 2.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204025243.8076=
57-1-wenst@chromium.org

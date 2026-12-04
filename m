Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796350045;
	b=jpXc/8pyZGOE85FC/pmfAT4XXZtvjA7uqnEq6zkmd/oqalADJcyesvwe7Z1T2iCIlTvt
	 tdMTga7guSYp7m0x1xc9PG9WWFrLGtKHKp81yo/w3hAkEJRhJgb0p7k1WjW6zqYC2BMRo
	 ykHIKlTMfSHFTJ0+1A6vKspxvc4Fs3Q2H0aDcYJGvu34VbJ8oT6oaCBorpowQ1mfuS8DH
	 NgOgMfxPWGnx19hp+jHYuJHA0bpK22Fcv4uNS8d2vJg5R2jJWLgNptbhWBXWSBHVt8vDT
	 rnwxR0rv4P31Xhu4C7tb1t2F6sAsmJRco365rFOEm5yYjzCmko9mz0fXlVQbAUXiz2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796350045;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=C7PQJx4Chh5ZFnulUjzAOFShQ2HwV5YGiLP04/K9dSc=;
	b=ZsSjwKKz+bLCiUNnlYIuyc6RdkQBElUEdNy+n3ZK9/3MSnataDYt6yRB+no7mG8oAEiC
	 g81d7vWFVczEnFYgSonfGjoUimVIxtFVR0h29zGpNTO7IryFwBaJsW01nmBMDmGmH7hJ+
	 tcI5Wp6An03+OFitg13uMi+cmQURBQqeue92VRKkkJoUf4RUeYi0JzyqXCsD7QNGvxNLN
	 Tvztb4raASA22ZVfxjePAO4oKDSJInsK6EqCneceT115pMjH4yV5yo8JoTJ81t90yqFTF
	 u23XRvlzpJmrjjLVLj3rKZCpIfYaMOS3GKXhTDdQlFjrshoPg8vgDDyh5qF0ocX8enA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QtZoiCpD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBE3E606A33D
	for <linux-usb@vger.kernel.org>; Fri,  4 Dec 2026 02:07:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QtZoiCpD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 992581F00939;
	Fri,  4 Dec 2026 02:07:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796350045;
	bh=C7PQJx4Chh5ZFnulUjzAOFShQ2HwV5YGiLP04/K9dSc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=QtZoiCpDA9xCmcJrkIbA51/LEHclr+r+TCVoX4Rj1QU/WskBKuqhSRJ1p5c+eyJXZ
	 RaUBbucaK+J26IJK1viYBXZmhoD34k28bXjU4mEgIgNfZdTqVH3Wg+5WM7g+IzWXx/
	 3PgcyCYSjJ00NyV46QmHQRQ7HmVECMG1rz7pgFhGQc4nM4ctdn4iVH+QZ0itqZU+/K
	 PGnoEqSUJuwBWadMo3AifY2CHcD/4O1qsUCQu+Cboi1OPMR7UmNoC1uX7vdGy1/v4l
	 eVyPuce9AXJ3KkqWAFW78QkzG1vK6H3TcYxHyWz/I+N5qKpOJVSYFZwY1dWfla+NGv
	 vp3buYqNjdDzA==
Message-ID: <sashiko-outbox-248945@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 0/6] Axiado AX3000 and AX3005 USB Device Controller
 (UDC)
Reply-To: sashiko-reviews@lists.linux.dev
To: "Petar Stepanovic" <pstepanovic@axiado.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261203-axiado-ax3000-usb-device-controller-v8-0-d5ff04febd4d@axiado.com>
References: <20261203-axiado-ax3000-usb-device-controller-v8-0-d5ff04febd4d@axiado.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 02:07:25 +0000
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list

Sashiko has finished reviewing this 6-patch series:

- Patch 1: no issues found.
- Patch 2 ("usb: gadget: udc: crg: Add hardware definitions and..."): 3
  potential issues (2 Medium, 1 Low)
- Patch 3 ("usb: gadget: udc: crg: Add ring and transfer management"): 6
  potential issues (1 High, 3 Medium, 2 Low)
- Patch 4 ("usb: gadget: udc: crg: Add endpoint 0 handling"): 2
  potential issues (2 Low)
- Patch 5 ("usb: gadget: udc: crg: Add gadget and endpoint opera..."):
  10 potential issues (5 High, 4 Medium, 1 Low)
- Patch 6 ("usb: gadget: udc: crg: Add core driver and build int..."): 8
  potential issues (2 High, 4 Medium, 2 Low)

Detailed reviews have been sent as separate replies to patches 2-6.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261203-axiado-ax3=
000-usb-device-controller-v8-0-d5ff04febd4d@axiado.com

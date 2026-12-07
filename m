Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796655821;
	b=SykfmFDczMHT8enH++CkDHThAgdRgiWBCVxZr4F+o0iCc3h9oHUGfCrgxrai71wS1a92
	 86SgiUkVq+MLqB76+Twyco7sri/aUenvjUzTG9T5eJd8GFmdbfGf7pXvsUFIUIkCX5g2I
	 jteY2EXdqzJyJCgee/dtqq3JtYa8qRLAP/KOa0yqmMrJ6J15bjcMG/1jOyIAIHSr4L6x1
	 ThHcmIIicy6h7NmZ1yJeqX2BV5jppTe3oYhcEBKjeXdCKPUqbb2UnDjaT/eTJapq2DKE3
	 EMK8/NFSoJcHMyLB9knXOf1CWzC8+ZGkrsDiElt+6sJMHzt658MIFydRYygfDzY9yLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796655821;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=XTgvdkcwRUTaLRYLiL/bbW48ptpaaFnJ2sAcpk5YRXg=;
	b=0ufJx9JMMfQMqr/6PsUceWwpHXJjHLeAGonLUmhE0VRb6UXwUUvWDWHUJxbH1nzslL+x
	 LeJYz4ojUzOpvUM/PVqkEndKbuYw8/DmSi4AkB0UUQhX7Gs9IPYiOrOO3J7NyKqjp7KG7
	 CbzSVWsQJl43U+fBQqQ8XWF7oZHUirbnSrxQh98UxaXM9zkkpjwnoCnVl8SI0FCeF/nQ6
	 P4fMt2aTe/3nrjMQiYWsdZTk8P2gt4rZJcajb+H3YjeUQpDF1d5jKFpyJt/GkTV+N2QTg
	 9vy3km4INQVUO9Uq/2XiCYn+RCsgwcalpiwSW/fnJEnbWYKLjLYJe+aYQTd8Tq6ZmFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OYNZtWqk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1A43606A334
	for <linux-usb@vger.kernel.org>; Mon,  7 Dec 2026 15:03:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OYNZtWqk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A1DA01F00A17;
	Mon,  7 Dec 2026 15:03:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796655821;
	bh=XTgvdkcwRUTaLRYLiL/bbW48ptpaaFnJ2sAcpk5YRXg=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=OYNZtWqkKeGlQ7ou3hK7qobw1ove4AOk0ObFYEQ7hFmuSLG0id+FzahI+PpLmSjF7
	 aFNPkl/F/tYZ17Jvj6sjjS+tGcA/NSiOWEilRLDD/U3qWy/lLSP+8vwZ+1cm6FwceV
	 z9goRJCq/2GUQHAJapFcz5d1tdf2SDk8oReUnZCXRMw8ujKnd4zqWPRx9gISoQ05Ik
	 id3MBCR00S8pi4/dGid4wTC3VOWTPakc4sdFfxJ/V5XmwsKkE0SaY/ikaEOlL8+1Gx
	 LLOimkHiWCxfoCbSMsSCYjNXmZpH1bC1oCCriWlX6fgwlvlIbKel1sKQyhO6uXuUVV
	 L0Z8F8b1sDHBw==
Message-ID: <sashiko-outbox-254310@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] usb: host: xhci: xhci_alloc_dev() needs to use GFP_NOIO
Reply-To: sashiko-reviews@lists.linux.dev
To: "Oliver Neukum" <oneukum@suse.com>, linux-usb@vger.kernel.org
In-Reply-To: <20261207142536.41341-1-oneukum@suse.com>
References: <20261207142536.41341-1-oneukum@suse.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 15:03:41 +0000
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list

> The function is used in the SCSI error handling path. Hence
> both memory allocations must use GFP_NOIO.
>=20
> Fixes: ddba5cd0aeff ("xhci: Use command structures when queuing commands =
on the command ring")
> Signed-off-by: Oliver Neukum <oneukum@suse.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207142536.4134=
1-1-oneukum@suse.com?part=3D1

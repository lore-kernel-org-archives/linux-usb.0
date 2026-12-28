Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798432725;
	b=YGEsEuvV5gbGZsk7jirdFqIskw7Eg/06KwIVaHPfQrsoJ7c+XW6lQ7KxWmXliFKN90pb
	 OiCl9f12dKAOHXDOKoZUnktthXR9AmyVR72L+CvmdojZ+X7HGqClCLHd6Y3cfP0GmCj0N
	 feyXbGWn1MwavUJNOuKvevhxG46DR1Ogyw65DFRrMMIGgN3nCWhUWRiD8IFXLDy+37I0u
	 fBTEx1vkTvPKS6IJa8yRIb1Tw0HOvwsM707OCVHPFv/59x3tw+Qrb++OztqTZ3Y8D7rXZ
	 cdxPhIVKWjQgSTU568ew7GfcbxuKPKM3JuvBawl3Sxx5lx9R7Vl/za3pG5V/g6O8wwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798432725;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=cXQ9VgG6D1MHWu9wa6DLtAutMvaatYkcnbGCtQd8nrQ=;
	b=iH9FMYBYtgJYTLnzmTLWZcHhTHLuh7/oV2tWrlmrWCVkeHM7FqY2H8ksk3g7R05M4SmP
	 GuxBuTrEXOWnAglIEjHb7YdILlY0y29FZl+Ps3q05G6JcvW8qGHRSZlc4ZEQJJN7v/miF
	 NCtNHP6J6+XVDBxsimas4/Os1r6qtSoRqvSp0RGanFhe9ACH5S7dEzB6m7lelCzmzVodr
	 gN5rlsu7fgvd1nnDZLv/HY1VkUg4nJ6RmudHVngGt1WQliG/6IP52KTB+3QMsc3NV0U+3
	 0yO0BuY8xRFeCOB5IfDSs3N/tssQjlEUvgmzeJwQ3MYiRcAHyjmNEeAB+9z/ZwF6t4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jiK12jdc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B42A4606A6BB
	for <linux-usb@vger.kernel.org>; Mon, 28 Dec 2026 04:38:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jiK12jdc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 259B11F000DA;
	Mon, 28 Dec 2026 04:38:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798432725;
	bh=cXQ9VgG6D1MHWu9wa6DLtAutMvaatYkcnbGCtQd8nrQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=jiK12jdcQNmKKsYLBO8a7z4d1YgUyS8n5wtgsVTiDGHI/zVmksfCeP9XJMsqJcIDp
	 VS6Layjd7IClbcWOUe0wfwa4U2fKY4g1U234DPc2qeSaloK99q5kfD3q286jH+D2L4
	 mSAiXeR76s6RPa/QAoqWEKUuFO/MYV8vlVfOLhWOrxwCGYpxj6yJYEdtDC9+jtdo43
	 Z1EOnm0Xq3ceBJE8f92l7aXFJAK8kKsZnj9f8pWuhXXdOO7+3v6meoOYHURq/9svYl
	 rOeIaVj6UtVeWBywtffghT880rzMyc/YmUw0q/htYTlKHpRnscPlBNmu/nECzz+BHl
	 sOYWPbHdgC+Cg==
Message-ID: <sashiko-outbox-289972@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 0/2] USB: re-read descriptors before
 SET_CONFIGURATION for ShanWan pads
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?VG9tw6HFoSBQcm9jaMOhemth?= <tomas.prochazka1884@seznam.cz>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261228042558.2838408-1-tomas.prochazka1884@seznam.cz>
References: <20261228042558.2838408-1-tomas.prochazka1884@seznam.cz>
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
Date: Mon, 28 Dec 2026 04:38:44 +0000

Sashiko has finished reviewing this 2-patch series:

- Patch 1: no issues found.
- Patch 2 ("USB: quirks: re-read descriptors for ShanWan pads an..."): 1
  potential issue (1 Medium)

A detailed review has been sent as a separate reply to patch 2.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228042558.2838=
408-1-tomas.prochazka1884@seznam.cz

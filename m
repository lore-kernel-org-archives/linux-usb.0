Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796154754;
	b=z0TihwrgixLGkk3JJLMJ7b/bZ2ZNoLgsQZmyyZtbZ3uVxe4c+PmjAWUe8c7jZ1hw6NP7
	 zVlBlL2Y6mbq+AVTB2OGC1xmTvXir+XIFndi1sN4eBJOAwGgbWd29R6p6HmEStTN/fySl
	 7yzdiYYyBkC/xAPFGvyOxZFvDxY2CRJycrpneFz2WWnmUHJfL7lyWmgRWhMWCzJeNvqqD
	 DPI21pH+Nfbj2KlpnYyn4RwfUEDBTilbPAnXVBTywu3pwazaTxbXIbF9HjE//Jb6lflLS
	 F1RvC//nIu2H8MWq1c4LBr1WDngMRWWYhzWjUWsXlAg1r0omFmA9GTUjaTWxRFWmdMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796154754;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=D0HFtLKaZipMG8pqJNS4sHsr3Ji4Vo8aTZV3B4Lc6b8=;
	b=BZV6zF2yd+nHooObK0dPhsgjYEvwwIe4q2fS8D5Co8CT1ycL0Ut7jgDQHxARUxy2ynrz
	 03au7oSKaKOfCnMT9ct23jrKjJ5gTD2fTRqDoNGKNEdDI91tVNjTAMRW8M3hqvwq6pe0n
	 LsnJ74+7ydvNbtoc1VBrDUBiEiD09IsySu9rCbixy8juPxUY5+c+WEZDVbcpwhmhLIlgv
	 5Jif9f/vGqFqtYCmmW6N4osKULkwN1Q12k9TaItIRaeatVcGbHxGys1OwsFGi3DcvOehK
	 ajIQ9Q4T+kTgvEWyZUdejMVTgW/6CYgcGz/B8JgG4S/v4OC/UoZhrVLU5Xf+6io4+Vw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iLwKquH6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4D8E606A31A
	for <linux-usb@vger.kernel.org>; Tue,  1 Dec 2026 19:52:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iLwKquH6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 91EF21F00893;
	Tue,  1 Dec 2026 19:52:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796154754;
	bh=D0HFtLKaZipMG8pqJNS4sHsr3Ji4Vo8aTZV3B4Lc6b8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=iLwKquH6LDLSk9GXZ350UjB6zGcC1swwn7cLEOrMSqRsWY2t0w8sKCAjCdgGdOnFu
	 GLMNCXO/OPZ2swU+LLcOLn2HDLaFnTu+LMOJlLEH27xQn1OKmhG0FitELNxr/EXjPq
	 YhaJIeW9EAG9vbvipVEw40Vooja+W4xIg0OPwFanmgVM6fLRWHeOL+wKFofy7M3J1p
	 e7U3QW9ZIAW3u+i7kT7Ew5StM0HGTPkFJfRHvMsOcRdWAON704SggIOvFYYK1rpFB8
	 MXU5DrRvJJIlNiKmzJHGNBCwOiln7o92dYeiA9FjrkLSWfwZpXh4z0ctOeGCgg2zbc
	 gyDjfz9JQE5og==
Message-ID: <sashiko-outbox-244129@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 0/7] usb: xhci: command queueing cleanups
Reply-To: sashiko-reviews@lists.linux.dev
To: "Niklas Neronin" <niklas.neronin@linux.intel.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261201194134.265480-1-niklas.neronin@linux.intel.com>
References: <20261201194134.265480-1-niklas.neronin@linux.intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Tue, 01 Dec 2026 19:52:34 +0000
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list

Sashiko has finished reviewing this 7-patch series:

- Patches 2-4, 6, and 7: no issues found.
- Patch 1 ("usb: xhci: simplify xhci_get_input_control_ctx()"): 1
  related pre-existing bug noted
- Patch 5 ("usb: xhci: clear EP_GETTING_NO_STREAMS when freeing..."): 1
  potential issue (1 Low)

Detailed reviews have been sent as separate replies to patches 1 and 5.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261201194134.2654=
80-1-niklas.neronin@linux.intel.com

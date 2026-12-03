Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796305866;
	b=VJ8WhJSRlyQC3zvyuvLIofb1eI6hz1sMxTRifKEsJ8wQqZLM3IZoDZu8RCXGHxp6LrgH
	 DwIJzhTABWWu1nhKBjK2xcrGi2t97yIPGZ4jLgK2Rcai+99CXSQ41lYNDP1XflY9pawTR
	 YebUwBx8hjRAUO0w7M0LeOwYRcat6YI4ehI0bfBsrgCpmhlTo4OtqJKNUJ3ppV3SF7/8T
	 iRw12eqrwL0Otf2lELLZ9NVlXBKQxU+Kai165DYiYxHetFxXvXFZdHcpwkT2uSgbn7uAQ
	 EwxOUeJAz4pUdIU6LWPCb/B1WLVZwxLRAdC8zd/qD9o0UCEvzzpMglHuf6tguI/4rUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796305866;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=odbbTv9P+AV3+NlMVB0m5fbwpFkR8SvkjUrvQ7X653U=;
	b=KBCzRTB3Ey5cyDycHbYoYl061yuqrhmWneM3BN/P6XdPnI0MYq0GScLPSCNx3c1bCaJu
	 6r//JtriRLcgP9hwqosw8QGhcOLJAoRCEqvQdLg+oGTcB2ZJVUg0Ax+Kh9sGHWxloGgSO
	 QOJwQRWXbMeLkaa48cxSU/g7+C6+tMO9rqfPEPm1FoRUtsGnanv7pUGvrwqCEYE+WIOcU
	 LcVNcfLEdj+Ch5pNKstGZWJ3MwSxLwmAbtKDVS/w2i5Q6n3+MnpBLwE/Rv52qDCSWIW40
	 C1W7UhIBn2SL5kumTEn7e3ZPiZKaEsSTiC0s132IUrGBqkLIyk1oicZ7QHGPwYvwQSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Aa+q8Ya9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EA4A606A335
	for <linux-usb@vger.kernel.org>; Thu,  3 Dec 2026 13:51:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Aa+q8Ya9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1638D1F000C1;
	Thu,  3 Dec 2026 13:51:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796305866;
	bh=odbbTv9P+AV3+NlMVB0m5fbwpFkR8SvkjUrvQ7X653U=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Aa+q8Ya9z0hTXTF5Ri5wb6J4eoM9rnGwoH2VVipAVC8R6jgBAMlBi5RC00FrrGihp
	 e4h4SxMztARQgGZyMYdKNVqmQxs2qxpeXm0SGwITAF0N1uHW31WHzVgwsjowVx4vp7
	 9YP7fWbfTHTIWRwrxIsKeetKEL90TO1kjrJFuo1qE6btrtCR5gbIZOfSFXExkk4qiv
	 APbwAtE+PCPPooPbp1rVidCmGMm4Wr/7FTxolmDLh/5juBzc0cvuZx+thSE9KkZNZG
	 1teEDmOUNzzYIesoM3UfcPPY+Sp/prXzUznhrhXY/TbsAYVsr6lI4BzhYP+4hlBNsy
	 OcrqzlUEe9uDA==
Message-ID: <sashiko-outbox-247891@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 0/3] Add USB support for Mediatek MT8189 SoC
Reply-To: sashiko-reviews@lists.linux.dev
To: "Louis-Alexis Eyraud" <louisalexis.eyraud@collabora.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261203-mt8189-add-usb-support-v2-0-9021c5fe2acc@collabora.com>
References: <20261203-mt8189-add-usb-support-v2-0-9021c5fe2acc@collabora.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Thu, 03 Dec 2026 13:51:05 +0000
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list

Sashiko has finished reviewing this 3-patch series:

- Patches 2 and 3: no issues found.
- Patch 1 ("dt-bindings: usb: mtu3: Add support for MT8189 SoC"): 1
  potential issue (1 Low)

A detailed review has been sent as a separate reply to patch 1.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261203-mt8189-add=
-usb-support-v2-0-9021c5fe2acc@collabora.com

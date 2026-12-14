Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797268305;
	b=VrkenTqTjUoSvYkWXVUNOKvhOznJEoUqHsIhCCB1kBzX9zpCLS/KCTOoymJeK1y5FJ3q
	 iRAl3EzOHqL3ShbVbQtytBgc67GBnfICx6wohKZZ/Z94z+N8GkBdfqd7KbULCGUjVtNND
	 D1d5jXViYUQS0soP/8+/AA1cZxSVPmujuo2NubSFIzgZmwspqR2kyW4dA2l4pHe7XSnhI
	 RKuRUDjGCu06B4WyNQZfnOfydlqs7AkU7P3fXfo5vklXEvBghkiIBL9/yFVJE9Egv/wtt
	 0yZM1EjSgrdDM61tWWyKCbcpFAOloWSAXsb67yUMB4ZXl67XtinBPZJRYNAAvry0lHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797268305;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=74MIeUxRcIMXHvaTKERN2mA4S+f95cFsB81EZLJn3W4=;
	b=1V8p3/GmbKX/I3ZtjeT8B37o+T+bjZvf6n1YRI+i4isJGkzmlCGmoxMNa3DMxS+wTLFH
	 u0dW3Xz9qYbGduNMbu42S43xBX7J70lRgvQ2IzQii6U5AMhlcXZmoGdyT/EWx/JgkqnLN
	 CneRcdi2yboyCMqeFW76eLxQeKu5cJqDhpRDy2FHr4zE+K5Ivjdb7jx2Sx34rSvb68DU2
	 kwU68Zn8A23S/G3cjr3JFw50C2ZnmmmGIPIDxMo6rYcjJBab1juqfHil76Ipu4SkTqcYY
	 1ABT6qQUFXnZHsPN8a36HcJj0qrS6Y+Dym40egp35c86owCDixZtj4RPcfhV+2YQvfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MCxJJNY2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3535606A329
	for <linux-usb@vger.kernel.org>; Mon, 14 Dec 2026 17:11:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MCxJJNY2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 65F2F1F01564;
	Mon, 14 Dec 2026 17:11:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797268304;
	bh=74MIeUxRcIMXHvaTKERN2mA4S+f95cFsB81EZLJn3W4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=MCxJJNY2q2vxRfJxzMZnTW2QTtlMhCy6v1d/nVgKzg5w7/k3ZFnTAPnVJVk5aKx/Z
	 veDj8Y9sIUs9wt6MNxRpSPKdRLpEcr3FE68zdYaN3nxnAlRbV6uI8D4pST2jyLsS8G
	 rN/PfCEg5f4p2bF7cxd0Pjxw/UWiiS/9zEbhp92/TqoRKMMZNQAyhdtTucU/Nl8bER
	 f+iL37jQwX8DfZC0DrXz+hDxhrgRwDqKcay4lkwYN/+bVlEiXWTBbQUJtdX2HLYbZh
	 kwRHd4KQ65hbdp/HlZxVitPVynwzvg4zHG9t3cq15luQ43G/qTVqmjLLfbG6jvUlQw
	 wKsAQu+8CPnUw==
Message-ID: <sashiko-outbox-269123@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 0/2] usb: musb: sunxi: Fix unbinding and rebinding
Reply-To: sashiko-reviews@lists.linux.dev
To: "Rajan Yadav" <rajanyadav0307@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261214-musb-sunxi-unbind-v2-0-a763be8ed68b@gmail.com>
References: <20261214-musb-sunxi-unbind-v2-0-a763be8ed68b@gmail.com>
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
Date: Mon, 14 Dec 2026 17:11:44 +0000

Sashiko has finished reviewing this 2-patch series:

- Patch 1: no issues found.
- Patch 2 ("usb: musb: sunxi: Unregister the extcon notifier in..."): 1
  potential issue (1 Medium)

A detailed review has been sent as a separate reply to patch 2.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-musb-sunxi=
-unbind-v2-0-a763be8ed68b@gmail.com

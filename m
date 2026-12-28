Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798491891;
	b=P7Qsdnrt7on2UUkt/wNTu8svp4+k9gkrOo3YFiEt5lnP/FDvRrj2+IFXiAd1IFPsjNHi
	 QXvGLuiQEw50XIWxIi6s3VpQQg+aylj8/NJ14jTAAFCvsDQc2gRC3LCvvwurTpn3UxTka
	 ALFg4Xm98sqlqJiFXIGoxoyVrdj5QDr3itV1GsINzK/9ocMDUwArIwyDdMSH99NObcfC+
	 1iMC0OE4MEAgxuHO+HjQ9lPOihEIGgiYdIwjUj6Qi8wJ503Y/x0XinTRzKb86y1YIwcF2
	 fmEe4+aRlLd/pYDR3VVZ//A+fHc8iyjN2m1zco3JV7gt9cPKQPMUk3ojwJQydykIUcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798491891;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=UNDHorbmCtd8JI7RmXx0wRGA/24++pvQ8tCEAkHv4B8=;
	b=T9Xc0n9RdjmTs7/jxgtvuru0UkFh1KrtVnohVotY7ITl9cZCd+NfQF3HRiyIJ3ZgTryQ
	 IeA5pDHviu/9GgzBEk86E4jAdrO+ILM8odSanxBR7nMFkLi5CHWJdUGIAmnAaQDYy6x/s
	 r0G8IHiuwdbsRcrXF9l7TaRZA1WE5EV41r6oFuRixlMvR1iz1M6dWthSbD64YlAnR3GMW
	 WF1BNcMknt7DjLVNN0PwgAvYOvAPzGHog7RnmPDiTnPTo4RODkUWE2oLU9OhwYK6PNBae
	 2dW/8dX+f5h4eZPvwxrXbcOnriyA4ECPN7KYH3KZzXykauiHQQr5oRvu1CjwiaaCnNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="ki+Vt/M6";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F24A606A31F
	for <linux-usb@vger.kernel.org>; Mon, 28 Dec 2026 21:04:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ki+Vt/M6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1D6F21F000D9;
	Mon, 28 Dec 2026 21:04:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798491891;
	bh=UNDHorbmCtd8JI7RmXx0wRGA/24++pvQ8tCEAkHv4B8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ki+Vt/M6vcUid9wS1a8qOWd9Ke7BNxNBi8G4q8RYzcgEDSGZ1XxnsotUxVCyTKV86
	 dzMyG7Q35lAKtJnKbfrWiJfQEzk2L5yKe64xKLzC6QNno7oZX15186+4cDU6FTcFE7
	 9eAKG5ULPUqQx+HuI2maBpNaC04AAId4dONBAmFgXWRFLcBhO65QcmOcCWyyAVguU0
	 5bnYQ5LYc6S6rRcJ6rftRXvCpGqXjqBjyUhX1RP4sdLngbnrWDRt30YITsC51WFeuR
	 QdYA5c8b7Pb9irWPR3YfNeO6d09IWg4Ne0JfJnZMBhsoKKA/Mq56iXwdaZ+aO1rRa1
	 Fs7JWFsLnXaFQ==
Message-ID: <sashiko-outbox-290873@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] usb: gadget: max3420_udc: Stop the controller thread
 without udc->lock
Reply-To: sashiko-reviews@lists.linux.dev
To: "Pei Wang" <wang-p23@mails.tsinghua.edu.cn>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261228205239.69640-1-wang-p23@mails.tsinghua.edu.cn>
References: <20261228205239.69640-1-wang-p23@mails.tsinghua.edu.cn>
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
Date: Mon, 28 Dec 2026 21:04:50 +0000

> max3420_remove() holds udc->lock across kthread_stop(), which can
> sleep while waiting for the thread to exit. The thread itself takes
> udc->lock when checking whether to re-enable interrupts before it
> sleeps. If removal gets the lock first, the thread cannot reach its
> next stop check.
>=20
> Drop the spinlock around kthread_stop() after unregistering the
> gadget. No other operation is protected by this critical section.
>=20
> Fixes: 48ba02b2e2b1 ("usb: gadget: add udc driver for max3420")
> Signed-off-by: Pei Wang <wang-p23@mails.tsinghua.edu.cn>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228205239.6964=
0-1-wang-p23@mails.tsinghua.edu.cn?part=3D1

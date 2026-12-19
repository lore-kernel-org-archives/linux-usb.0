Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797672489;
	b=fPpbjv7iC1sTeW3VWtSDjs29T7uGgxjDweGDPfnnptcN/qen8fOYhnPWxvGbJjObenpL
	 B1Id6Mkz0TiTO5Sh3zfSqP7CTeM600a2CjKrPgM2Kb7txhaXqVtrBtQoO112MLH7vWpXA
	 c2yWtfGiiq2NEbNDd7kswOdSnonlr356Rw17bzz/KBsjVvnyLFELfFSR+aTm3QvmWo7wb
	 8/tZljHkvrQMhMce4S7b69D4/FmyXDZVcyJvHqiTVE4+BM0bdSuPc99fe4EWTU3w6zm4j
	 BFSTWJvtKQWmDTP64+8aX6bKiNLudjxud7170bxSaL8+SNiIVtLYI3rUccewWweqtqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797672489;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=1nsAGKbOsm8JHYSUFBBfPO8gJ9A2DykCfklNCNvgsvE=;
	b=QcIDcgp8X+i1TGM6cik7yKHHkW7GX/xIPVeEBy7i+SUP+lnhjj3756pqc+IjeVON5+5V
	 nBzJMqo4F3YJY5xmiNKKgTMoy6HYtNBuWERsLZS73Dg2RBh10z72qrmPWJ1oJaBJCXxW1
	 HH82lXa0bnLeuUuNQol1/eGD95Mh5xKpp1j7XZwT81MJicbhFE3mAi4mEhvgj8ww0idED
	 uEN4zv6Tllwg8kViL1PQk15NGHdDqM6xXDuvq7kZ7A1xZ/mkTXdOmvV+YpNfJ4puYJ2gX
	 LOKh+vHbFnMnCcBc6WZxO/uBdMyZJVBOj2uBLe00aVMdlqfj2F32VGA4f7+c/qTKoIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PuUHsc9P;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AD00606A32F
	for <linux-usb@vger.kernel.org>; Sat, 19 Dec 2026 09:28:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PuUHsc9P
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3A59B1F000D9;
	Sat, 19 Dec 2026 09:28:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797672489;
	bh=1nsAGKbOsm8JHYSUFBBfPO8gJ9A2DykCfklNCNvgsvE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=PuUHsc9PSLeLE+WKpdVlFlthsmcnOsmt5iymqHf4AKgNZD7G4+7vKsa0sUcMLpVFF
	 hhaeyr0/1SEpW4f4sn4uwcvt2NyKT12naQv3XMdRQxk6rg4S+yXHbFcv1C402khNqC
	 9rJP4uYo8gf5lcfAx1AeDjTetaz4Rq6kjw/oQjniQBmTj4rL3Uq0m2PKdelUKubM3V
	 b/f+OsCZiNjV/e5pDTEjbuvh8q/WHZJw0E+lvGBY1nibSxKOPHD/qaiEHPbpLNKpxa
	 Ht9FCABFgnxOLRlGH9nQCb3GQ8X43Mh4d8c9bwo62mciCpvwNEkAwUQwOUtG8a9li/
	 dJ0+t0/9oxJyg==
Message-ID: <sashiko-outbox-279270@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 0/2] usb: dwc3: meson: g12a: fix remove() teardown
Reply-To: sashiko-reviews@lists.linux.dev
To: "Haoran Wang" <wanghr2026@mail.zgclab.edu.cn>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <179767187900.6360.16732337258896453912@mail.zgclab.edu.cn>
References: <179767017329.10732.17414628640517495332@mail.zgclab.edu.cn>
 <179767187900.6360.16732337258896453912@mail.zgclab.edu.cn>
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
Date: Sat, 19 Dec 2026 09:28:08 +0000

Sashiko has reviewed this 2-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/179767187900.6360.1=
6732337258896453912@mail.zgclab.edu.cn

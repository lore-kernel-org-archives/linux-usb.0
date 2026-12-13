Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797126333;
	b=EACJjXw1emR6Wt0RapBYnVa/mF3V2CzfDibwOcSAGUYxpQixzH7zmDS3iJLcTJBgIMYg
	 jde+FsWY3JOmgHkMtD6AguHqCv+bbJKKmdHH/Md+3Za8xfdhgooRnRD22yN+6A9aGyme8
	 xRzkMAfgYMXTYa7H6TUgkpQQRkOlqjLp/cAzTxrNbjmGqlWoQY3nrXCpxKa67ZHRnmj5d
	 eFBF/P3LPzUlXUmTBbQ9XXA9eDK5aXAYB3IM1Mi70+jMcO7O17h+NnVAm5wNJOyzdwQTF
	 5p/fScrPTiSHXAbvJ6rBtOMwCSL+XBPpIay1U3RUZwAlfLCozz7AwnuNB9BSvYtjRDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797126333;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=yq1IGyCoPflpcmKL2DzZXlZGNPJLSr4KfrGA3KERfP8=;
	b=KC6GJNbcTBm9pxJpybbOKEctmltteCu5hVnl1FIhsm6laAJUTq71gseyg9bxdLdsP8kD
	 hbuc8wBtrnT3JrY/NEJx+zP1mlj/hQFs5r/pbTe+gDEC+Y42SS5I1mtjmFMSQ0ctYnYvT
	 OlofCa61RwO/bNsQ9IRf179t6mKWVD4LE62M3UrWLzTw7ukglj0siacSwVHAqoo4t42x+
	 KBWg4Zoyg6s7GONsHJ5jTs5rcHJmuVtBdRaDMzKl8ovMYL2aTvUxHO0wJXcfER+DI4vyu
	 4rOpDxHKlyxyz+32Ryl53CBgOIaRl/iDh3T7v5WcfFvT7TVDww8t8gJSKjbhA0YeKKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nTuhyFEZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA003606A334
	for <linux-usb@vger.kernel.org>; Sun, 13 Dec 2026 01:45:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nTuhyFEZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 500BC1F00936;
	Sun, 13 Dec 2026 01:45:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797126332;
	bh=yq1IGyCoPflpcmKL2DzZXlZGNPJLSr4KfrGA3KERfP8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=nTuhyFEZbhLVOsb+0dQuRD6qDAFni3vOMGMpWBoVWp8EtZLvBtUYvDM/+oxWRouFT
	 db4bqRW57q0atS6JSlGcUDb26M8hSW48ARfCm3l4Vv36DttLkn9PlLr79jbq7iqNy/
	 K0jhZH5hiA8YTkeUOoDQX2wqlSvJHwPxbzoWe6S1ynUDG7jQnN3j7nFNevSljJVjDe
	 gw4rQZH8Df8GGIcFlI+bfNf0QOg3IivNX8WJNdAt1Jq1HBT/v0UC2xRvmQRrspVSuA
	 W6BYcHuHu7+rdLEzInQr5dhyi1eGtZ0Wv6XB+9+idwsvkuwZl9oN9OYmgSlusAsTBP
	 ZjESh4Ja7hzcA==
Message-ID: <sashiko-outbox-266183@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 0/8] Add Allwinner A733 USB 2.0 host support
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?QWxhc3RhaXIgRCdTaWx2YQ==?= <alastair@d-silva.org>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261213013127.3204917-1-alastair@d-silva.org>
References: <20261213013127.3204917-1-alastair@d-silva.org>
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
Date: Sun, 13 Dec 2026 01:45:31 +0000

Sashiko has finished reviewing this 8-patch series:

- Patches 2-8: no issues found.
- Patch 1 ("dt-bindings: usb: Add Allwinner A733 EHCI and OHCI"): 1
  potential issue (1 Low)

A detailed review has been sent as a separate reply to patch 1.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213013127.3204=
917-1-alastair@d-silva.org

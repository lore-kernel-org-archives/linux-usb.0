Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797066005;
	b=DD4TZ/+NdXJBjyzoeROz61WvgaEIdpBWGo4mSHRwP5yidgY7Kwzi56gqseH6EZ6UFbzH
	 6P1auNoh/9OYReHicts4ZvXESWdWbvQCkeWW5M4FAwZ/Hz3jVSyuPDxw7pn1SoM84ANhG
	 NTEiS23ki4S3s035yfQVukYw7yXtEYv0OXXpJknOSvy7mQXt3hXhGWCxO9JwNZeO91X7B
	 NIlVtzOI8zbA+v8GUFWcOXhuNPTRNp69QacRTikcMr8xqQndidFbiCwkmi53Gc5nYXE6m
	 7vyoZEYNIeTpFxX5KJQfXQFPmgFXQKEkBSUZl5dtAGn0WNiKvQNIbuzMBBP2HNK68vA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797066005;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=E43kaXE4d7s9ho08RrG3voc/ZnHCkOM8cIZBANG0Z1E=;
	b=As2njw1wYGdgAbiqsK1BNUD7K+Jt4CM609SYiaxZxij7FDGQIpMVfmRWKldVOpLGkY7P
	 VsBdI22UE5Sj9Hw0zgiXdIyIETtv5YL+hQPVCySNUXXbjU1/X/xg8uvAjdSl9VKvRJmad
	 +XcyKqLSsftTksQcaCFjrlGSX7YMvQ3Cl3+OpfXJ5qYpFx2KhuQ0e350gefoATFOhntac
	 G3bEg9Ax0mUPblzf6uhL4JuSTzgvbYEy/Y3EhXWJODsdJD1pzbMUks/EP1nM5cg825TmU
	 Fhn8jtz7UAZFSH2QJoo9UXvmsxKxhYTbiULcysdhuXo4FhuPfoTHqgN+pbep1I7YELA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lwBvOgmn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD5B5606A31D
	for <linux-usb@vger.kernel.org>; Sat, 12 Dec 2026 09:00:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lwBvOgmn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 60D451F01562;
	Sat, 12 Dec 2026 09:00:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797066005;
	bh=E43kaXE4d7s9ho08RrG3voc/ZnHCkOM8cIZBANG0Z1E=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=lwBvOgmntkOOoxe5t88qnn6F7nHp9wuEhX67X2jmNMz+0P+gojfBfDVzIyqc6fIBO
	 t084fxTv9eXYUWET9EJy77506Q0AahbDbeptk+DUoO3Cp21zNDV3929X8KwMqzMGeB
	 SE13NIApfH52T45QymtEJsI5vyo/8dEz3JQgfynIcK0dQncRwmwnEJTyzHKEp5chcp
	 XPlMPluqusLNBgKiJdt2XDIuJSNi5tKbeJQkq/bfhfd9/cW8F3maxwYsObXChrZV07
	 GDDyAFWB/W0sQRMoEPQvL/1dzotqTP5QFdAG9xkT+XLmNVgNm+wwLCvvF27G41e6Ew
	 XhEOI66Qi40Yg==
Message-ID: <sashiko-outbox-265250@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/2] usb: gadget: m66592-udc: guard against empty
 ep->queue in IRQ handlers
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ziheng Wei" <zihengw03@163.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261212084801.58866-1-zihengw03@163.com>
References: <20261212084801.58866-1-zihengw03@163.com>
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
Date: Sat, 12 Dec 2026 09:00:04 +0000

Sashiko has reviewed this 2-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212084801.5886=
6-1-zihengw03@163.com

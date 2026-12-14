Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=77.75.76.210
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797290619;
	b=QDQagEV1uK2Q/5x+3IfcmgYEZgAcGr3bvRL/C8+44FXYn/x5Alv7dSfpZ0o/U47Ihrx0
	 3gbMCI65BM1PUuJln4DaWORAS/B7ZnODHrxuvuGf7VE51UWxQQ2s7ANe46HwHilOsLGhA
	 WAglh9HztMzQnwmWMskKcZMhL2keXhbHJNYfh6j8mX/DnZu7Oz4s9+gSPLlRFf0r65vVC
	 KUxn7Xt7hpOb+9vlhu2UTUq/EXyFIIY9kVBbsOnl3givnhbfeEtCm9uAFeR21yTRufQf/
	 ui5mU6U0KQqz1Rs4kBytG7zXpY2BeU1Ia98KIKJyZjq7p454PUgmgD5MMN3pYE5qiSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797290619;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=/YvmxWKW7dkzC3lCdn0kXhyyRyAu3ZRA8ZKc/ikwHG0=;
	b=ai7bqil51Dcm1vZPniw8JDdSyKCUMvPYsdM+u3/LVyBtXRt55y/XSh9YG85eKMQ+WneR
	 2uN2xVgZUUo6X4W4xUMtEyiF2MdFAvuizGnlAOaJQdIRSODA3scMZF8DKvpXm6Mn4TdHR
	 AQPjIsVP/50ISHqh8E7xVgpcqbNW77m+QkSIfE+aHHLTFk5hvuIgLPE+HQa9+LioDO7OC
	 u7MWzk3q2sEJ/iUvPdbADn0+pTqLZape1QkWrilha3AwQFL+mqe5kCnoVESArFuW8+qDI
	 h49VqbvnnSSfTWslLYtAWHiO41LJOeI3ZVlOGX49oV3ckJS4CGwE1EY4XyR+T29Ah6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=seznam.cz;
	spf=pass smtp.mailfrom=seznam.cz;
	dkim=pass header.d=seznam.cz header.i=@seznam.cz header.a=rsa-sha256 header.s=szn1 header.b=zmDHbgjN;
	arc=none smtp.remote-ip=77.75.76.210
Received: from mxd.seznam.cz (mxd.seznam.cz [77.75.76.210])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C84F7606A31D;
	Mon, 14 Dec 2026 23:23:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C84F7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=seznam.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=seznam.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=seznam.cz header.i=@seznam.cz header.a=rsa-sha256 header.s=szn1 header.b=zmDHbgjN
Received: from email.seznam.cz
	by smtpc-mxd-6df5d499bc-tblkt
	(smtpc-mxd-6df5d499bc-tblkt [2a02:598:96:8a00::1200:70f])
	id 756f7fc9c5194d9973784f94;
	Tue, 15 Dec 2026 00:23:15 +0100 (CET)
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed; d=seznam.cz; s=szn1;
	t=1797290595; bh=/YvmxWKW7dkzC3lCdn0kXhyyRyAu3ZRA8ZKc/ikwHG0=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	b=zmDHbgjN+k5xyLl6VNrSNG2oluHcmB9S1MbAWFfveiq3WW0KqbPw7/XqmlN+78g9i
	 q2XYmwtYWadgYYUXlSGFIKdLPeUz6w/WskpJqvAagyS04wta61So1jTRB7zclZX/ap
	 vxPBr2BsMxI7QDOlI1qVkkS40EL03mJetZYdfyr8OUrI9Z4n043iM5T6pmH2XpucJy
	 HVGljPC5zgAyRfzGtOgWDjEkj8jRFfbR4/dYgYS11yGutDSTZfanJ4dMVyDJG9GMA1
	 BiQBECzmhGoALQlUlZOftRDLbQ5KbQhqScTaVxTZGQwusKeEJKWhrYFouGG1Xs297c
	 tY5ei9Foo7qvg==
Received: from NETHERITE-LOPATA ([5.104.23.254])
	by smtpd-relay-d844dc688-5c2qd (szn-email-smtpd/2.1.8) with ESMTPA
	id 5fd1faee-28f6-4265-a0ba-815503342e4c;
	Tue, 15 Dec 2026 00:23:09 +0100
From: =?UTF-8?q?Tom=C3=A1=C5=A1=20Proch=C3=A1zka?= <tomas.prochazka1884@seznam.cz>
To: Alan Stern <stern@rowland.harvard.edu>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Michal Pecio <michal.pecio@gmail.com>,
	Nikhil Solanke <nikhilsolanke5@gmail.com>,
	Ishaan Dandekar <ishaan.dandekar@gmail.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	linux-usb@vger.kernel.org,
	linux-doc@vger.kernel.org
Subject: Re: [PATCH 1/2] USB: core: add USB_QUIRK_STRINGS_BEFORE_CONFIG
Date: Tue, 15 Dec 2026 00:22:50 +0100
Message-ID: <20261214232253.2490066-1-tomas.prochazka1884@seznam.cz>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <f9c4c1a5-a43e-43e5-a03d-fe6d73ed9c85@rowland.harvard.edu>
References: <f9c4c1a5-a43e-43e5-a03d-fe6d73ed9c85@rowland.harvard.edu>
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Sun, Dec 13, 2026 at 09:12 PM -0500, Alan Stern wrote:
> Instead of adding a new quirk flag, would it be better simply to read
> the strings first always, for all devices?  Would this have a bad effect
> on any devices?

That's something I considered, but I ultimately went for the quirk,
which seemed like the safer option. I don't know of any concrete reason
why reading the strings first for all devices would break anything, but
I'm not a USB expert. I'm happy to send a v2 without the quirk if
requested.

Tomáš

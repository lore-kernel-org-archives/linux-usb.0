Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796918752;
	b=biHmxihQMK1n1+3lzhdQPGM2Nbyyh2A4Ndcq8fWN63RCZuAYD1rzAze1Oi3nF99Z46ZV
	 08C1eaCig5X0u9mckvOl2Eeik5Qw4uwtNbzcwVXHKG3mDkhz3uRFaoUuJX0fBqFRXrvhl
	 u+6mDaI0afgRD4sEdEHrYmQo5dt4IsMuvcCdus5YmsjI1WqQhkihVyQu8fAXiwJNs6tPg
	 0vueGPlAdpLyfQKyE02UD6Xwndz+9Z0Tw1yh1vIVH1mzjJYFCYi6q6GAAu/MBD99Tfhtr
	 BuKp37jAWSMRR7c1Ls3kIM0b4Wp08fdSoxvVTL55Cozy2S0tkfRHnIMZQfvCpbFjKfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796918752;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=HqsWd7XrAmJYJFuylXsaneA466HJUH+xf5vNbTalh8Y=;
	b=ifARqCal7+MIeLrpx5gR4vphAZoEOE9mwYtLkw8C4Ku5PX8q4C48aZDfTcF58OuQCnTb
	 TZH8xxKn8MdGjvdlScgqKFHjylmKA0Z3vwAyaHthW3zYdF+jDpwsVItzbaoSA7lfeYNlv
	 fgbhyGB/iypbiuVH5UwMF46vGDWPI9G1gK21lBKJCUoKV5Lc6UUP5XmWtDkodirOxOOl0
	 a/4cgICdyVvfgsDowPd1JLye70FPnwcVXyze2igLY/ut20Ps84ydKFPQMnedZoWyvRjNX
	 2P62fpXXsxDZ6IYg5ZaRc/Xc2y94pnQz9r2XicHH/YVZ5SK8zvlcFjzyjTadiOfEbQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=o1EBgnOg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90042606A330
	for <linux-usb@vger.kernel.org>; Thu, 10 Dec 2026 16:05:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=o1EBgnOg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5A8631F00A04;
	Thu, 10 Dec 2026 16:05:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796918752;
	bh=HqsWd7XrAmJYJFuylXsaneA466HJUH+xf5vNbTalh8Y=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=o1EBgnOgU98kEEwZEjxSooJJWpjoJIwg1lCg9eliEXTHUcyE12JHRSssAEs7JnLYD
	 oMJsDb7oedCBjVbhg41HtuvJ8xhR8YFQrDUtq4WhbN7oD1D9yEKqbd4C8C8Wdq6Hzt
	 4v/fAAa2s2YA2MOnkC1C9TgNyPV1D3jPFUPDViSFXirIZI9VdNBbKOkqcBtJDygI++
	 cO1KuDBPib8XEYHCor4ZZcfcSn2A0v+KzqXCw3ASKM9bRGCiN2/TJ/dKM/V39b5r45
	 k825hOrXmKhd6LAREk1hLVA3uJOHnLnwm1HYuDYYCxPOZcdbZJ6Ke5l7SLBBp4pgsX
	 l23MhxgUY+6KQ==
Message-ID: <sashiko-outbox-261542@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 0/2] usb: misc: onboard_usb_dev: Add support for JMicron
 JMS581
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alexander Sowarka" <alexander.sowarka@linaro.org>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261210-add-jms581-dev-v1-0-26c6d085c2b0@linaro.org>
References: <20261210-add-jms581-dev-v1-0-26c6d085c2b0@linaro.org>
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
Date: Thu, 10 Dec 2026 16:05:52 +0000

Sashiko has reviewed this 2-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-add-jms581=
-dev-v1-0-26c6d085c2b0@linaro.org

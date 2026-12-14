Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.120.83.83
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797264104;
	b=yiM3kGZ3TDH00AXPs/C3+ZDly7IazqPJULSerAVRCyPwC2Pj/v4uCMJHrxcjCmy2Rzsx
	 5VHMkuBiz25hvJ+pxmNzDZvFtLraKxd7rI6kcqxo2qlYYvlG0PJvyOUahg6+rCV72Gyy/
	 h89MppXHd8gC4D4xCqzz1MipQt3AJh33lPdorKl6S6YEvb7YZKZ4l1NftqElsec+RtUSd
	 h2qZyTKP9qM8bf/j8PN5RFM3o+6G8ewM+ha73jBnmqM1jL8VVz9Lr5jrPAEwHH6o8osat
	 4I49ipwcdmLkg9cI4jB5zDulHbfZyUMLngBHpGLVkFRmQr7vwMeaiJlQST4nmn66wtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797264104;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Report-Abuse:Feedback-ID:
	 X-smtpcorp-track;
	bh=+cCtb3b1/tmPTq/Xm8592tJmSJjXW9X2EwUCw8DSAAg=;
	b=C01RcBdI5BNCm2PIWTo1qQQQK/OW2cmsM4UMPw9KiSgDf9bXEZFV8ba2j19l1gBh8y3g
	 y+q0XvEy19mylKXxRnFPNqDddSFICQoz2Q31mSRbLmDovQX/pCg6o1Pezt3JfGwkmo+cP
	 qTwcGZFX2z5lsRSGWL6GO2JZ/xZoVpxN7j6MPQQ5T6BNEsCvYJTTqnrsw43m3Bxkq4tB5
	 6KTiDBuUArPi3RNKh3LLyRNJvb9gHqe/VEMcqGf+5dGy3o21vC20EHPkVNTKWJiXtBQ3K
	 R4aEUl+53u/3XF2MNeeYrylqfj4LGgGXSNnjpg68ZapgFeWf8UzdZ6KkFrlpzoKehhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=marulee.dev;
	spf=pass smtp.mailfrom=em1321796.marulee.dev;
	dkim=pass header.d=marulee.dev header.i=@marulee.dev header.a=rsa-sha256 header.s=s1321796 header.b=ZZ+u0V6l;
	arc=none smtp.remote-ip=158.120.83.83
Received: from a4i851.smtp2go.com (a4i851.smtp2go.com [158.120.83.83])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDF72606A31D
	for <linux-usb@vger.kernel.org>; Mon, 14 Dec 2026 16:01:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EDF72606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=marulee.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=em1321796.marulee.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=marulee.dev header.i=@marulee.dev header.a=rsa-sha256 header.s=s1321796 header.b=ZZ+u0V6l
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=marulee.dev;
 i=@marulee.dev; q=dns/txt; s=s1321796; t=1797264102; h=from : subject
 : to : message-id : date : list-unsubscribe : list-unsubscribe-post;
 bh=+cCtb3b1/tmPTq/Xm8592tJmSJjXW9X2EwUCw8DSAAg=;
 b=ZZ+u0V6l0QUgOZGBKSUrIfFZ3spAdltYYo2qkWywbMYwiZbG5xEVf5ZSy0dD4C3VB6xMW
 AR9jXxLQBSZ+qUMpVqezrtrR/c3Hdt929rY4rEbVwWt+UOB5dvdkOsTHJfI8UB/dvVbtglU
 fR89XV8X01ST16JNUM7tZl25w9yylvqyWckY3IJJRQp4VnpqjbOFSZKXgwKcb1EzG82dL3U
 gWInfg7/OavkkkoEQk7lwQyzSI8RqXW8TGwAUVhFx2HPziztADZf7dTS7jVzvSNtfkT53dc
 jza4zl7sRG5YPXpeAYNuGro75QZfcdytN4o2YKYmZSMaI/7QCqT8sseeHxyw==
Received: from [10.158.251.100] (helo=localhost.localdomain)
	by smtpcorp.com with esmtpsa (TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_256_GCM:256:X25519)
	(Exim 4.100.3)
	(envelope-from <contact@marulee.dev>)
	id 1xd8Ua-4o5NDgrqvYM-nVpv;
	Mon, 14 Dec 2026 16:01:37 +0000
From: Yongjin Lee <contact@marulee.dev>
To: gregkh@linuxfoundation.org
Cc: stable@vger.kernel.org,
	addcontent08@gmail.com,
	shuah@kernel.org,
	valentina.manea.m@gmail.com,
	i@zenithal.me,
	linux-usb@vger.kernel.org
Subject: Re: [PATCH 6.18.y 1/3] usb: usbip: fix integer overflow in usbip_recv_iso()
Date: Tue, 15 Dec 2026 01:01:11 +0900
Message-ID: <20261214160111.208-1-contact@marulee.dev>
X-Mailer: git-send-email 2.47.1.windows.1
In-Reply-To: <20261214141038.1276-2-contact@marulee.dev>
References: <20261214141038.1276-1-contact@marulee.dev> <20261214141038.1276-2-contact@marulee.dev>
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
X-Report-Abuse: Please forward a copy of this message, including all headers, to <abuse-report@smtp2go.com>
Feedback-ID: 1321796m:1321796ahC1hyf:1321796saNH9ZsXw-
X-smtpcorp-track: BgciX00sQSKa.zKcC_8RXFKqF.HPnk7ApjMXF

Hi Greg,

It looks like the Sashiko bot has found a problem in patch 1. The same
problem exists upstream as well, so please do not queue this series for
now, until it has been checked.

The same goes for the other three series (6.12.y, 6.6.y and 6.1.y):
patch 1 is identical in all four, and patch 2 does not apply without it.

(I wrote this in Korean and used an LLM to translate it.)

Thanks,
Yongjin Lee

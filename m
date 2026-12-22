Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=93.77.172.86
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797939210;
	b=szYVVj5XVW1ZrAIhSGl/hi4GXHtiBOYKWTDplyb6u1q6i8AT5pcUqrO7yGo9L7CJC61H
	 SmFlbdGcV915ecMQAMFPt0P84UD0us0wd0TNLmHOmnzoR9TRr9pjMK42Sa9hwdwwuurHb
	 wDMKbD7wx0hshRweiu7lXt6VOC9gU5GSP6LAHE/8QShK+evB2NTI7b6gsz9Mu+swmfr+G
	 6sBJB6fiP4rDMlt2RFkEaUdFLFDzc8C58QpnN7FFUql9GYhwSUbTNqgmZeVs/7I+XJKfo
	 P2dFA2P/vkqvsLgj56z1xl3yZ8jhQDMxz13mje8DUEVvRYIZyyx1Pcs3MWKnc2mAgfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797939210;
	h=DMARC-Filter:Received:Received:X-Yandex-Fwd:DKIM-Signature:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=MHfTMtK8iZlemNCKOgNdlISce8G6zhCcoohXdEty7B0=;
	b=5pgqPlFR2dJ0p4i1MFJWU3jiKpmm5P4z0c4xsK6RPHIwZ20k2GAeHdrbH+Op9pLDMCU0
	 d+B6fuK6LdniPxxL8xRVqf0fOspSZCAu2JSg8nUHDmixKDDTnpq5bykpJVDcHRfyThn2q
	 jBCyAASpDjKJcj1b5/0k8wnGW3dj7OXHEr4QRuahSXoz5uRtRKOEVMrIDvUiM1ygXug3a
	 TO49qzAQlrqeCPc2E8up3ZvIukB64kMZyZRjhZyaO9oyCtHmMSA8eBB+RI0vwcm7x9cru
	 k9JDgqcD/PID4LXbsGSSJVLiIiFoiL/iZTurMxZnSv8QIfemRE5mFDFcWJcsvDiSAwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yandex.ru;
	spf=pass smtp.mailfrom=yandex.ru;
	dkim=pass header.d=yandex.ru header.i=@yandex.ru header.a=rsa-sha256 header.s=mail header.b=gtnZBNn1;
	arc=none smtp.remote-ip=93.77.172.86
Received: from forward501e.mail.yandex.net (forward501e.mail.yandex.net [93.77.172.86])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE02F606A334;
	Tue, 22 Dec 2026 11:33:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE02F606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=yandex.ru
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yandex.ru
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=yandex.ru header.i=@yandex.ru header.a=rsa-sha256 header.s=mail header.b=gtnZBNn1
Received: from mail-nwsmtp-smtp-production-main-78 (mail-nwsmtp-smtp-production-main-78.yp-c.yandex.net)
	by forward501e.mail.yandex.net (postfix) with ESMTPS id D231AC00E6;
	Tue, 22 Dec 2026 14:33:18 +0300 (MSK)
Received: by mail-nwsmtp-smtp-production-main-78 with ESMTPSA id CXdxq8weZqM0-t0RflXg7;
	Tue, 22 Dec 2026 14:33:17 +0300
X-Yandex-Fwd: 1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yandex.ru; s=mail;
	t=1797939197; bh=MHfTMtK8iZlemNCKOgNdlISce8G6zhCcoohXdEty7B0=;
	h=From:In-Reply-To:Cc:Date:References:To:Subject:Message-ID;
	b=gtnZBNn1k7DSYDtcg+KQFpCodLlHaSNlz8by8voCAl1rlu+LLh1VApoBCqTFtIvIt
	 tZK+kHTjj1Wac6zm4IaYj+JtT1mMm4/ybQvyDsGI1BxXB0HD9k4s5lkQ+EuaBhS/2W
	 2i9ypJ0miy1lwKT+1FKpA2XJPVMzjWw9MhB53Sv0=
Authentication-Results: mail-nwsmtp-smtp-production-main-78; dkim=pass header.i=@yandex.ru
Message-ID: <dd66f5f6-8fd5-4615-b53e-d356b4b1ef74@yandex.ru>
Date: Tue, 22 Dec 2026 14:33:11 +0300
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [RESEND PATCH v2] nfc: nfcmrvl: fix skb leak in
 nfcmrvl_usb_nci_send()
To: =?UTF-8?B?QmlsYWwgWWF6xLFjxLFvxJ9sdQ==?= <ahmetbilalyazicioglu@gmail.com>
Cc: David Heidelberg <david@ixit.cz>,
 Jinning Zhang <25031212117@stu.xidian.edu.cn>, Bin Yu <byu@xidian.edu.cn>,
 Haoli Zhang <26031212468@stu.xidian.edu.cn>, oe-linux-nfc@lists.linux.dev,
 lvc-project@linuxtesting.org, linux-usb@vger.kernel.org,
 netdev@vger.kernel.org, syzbot+6ff33f5523299c56d363@syzkaller.appspotmail.com
References: <20261221135756.427301-1-dmantipov@yandex.ru>
 <20261222102806.95399-1-ahmetbilalyazicioglu@gmail.com>
Content-Language: en-US
From: Dmitry Antipov <dmantipov@yandex.ru>
In-Reply-To: <20261222102806.95399-1-ahmetbilalyazicioglu@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 12/22/26 1:28 PM, Bilal Yazıcıoğlu wrote:

> Both issues have already been addressed by the following commits in
> net-next:
> 
> bf93be237fda ("nfc: nfcmrvl: free skb on nfcmrvl_usb_nci_send() errors")
> 301cd3d24c24 ("nfc: nfcmrvl: drop tx_in_flight when URB submission fails")
> 
> Your patch therefore no longer applies on top of net-next.
> 
> Could you check whether these commits also fix the issue reported
> by syzbot using its reproducer?

Yes, these two fixes this leak as well.

BTW get_maintainer.pl seems says nothing about netdev while
looking at patch that touches anything under drivers/nfc.

Dmitry


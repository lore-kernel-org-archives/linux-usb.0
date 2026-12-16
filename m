Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=111.22.67.135
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797389698;
	b=aDypv6VZy8cAz7DZbSXbISBP8ZK2H1+l26FJrtAHnwjA6W5H277mNrumSOzo16jCTEta
	 hT2TP1oO83RF0njAV0w1/RFuzRhgzP0A+FM5gxDOdmJ4xAqUu2vDVYmGjNZCOUH5uQRCO
	 2ydHfTFUU3bcEUDqVWTwtlfVGM4OBRDG3Q7DlCYgYvMvgcyDhUMp9ZISLO2HXCJRUfw5u
	 lw1bliscbsx3bJwwELXtZY6qAEDPebDeE2HUvYDyoZO8g9Ht/ccBFsBfI2kH5xfhP2NyN
	 PI3DD7mi2/5if68mStUB3lG6WOb6uEdKV/vZkKC867Br6eEJJYVgjdm6v6Ky5R4RbTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797389698;
	h=DMARC-Filter:DKIM-Signature:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:
	 X-RM-TRANSID:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:X-RM-TRANSID:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Byst9IPgDW53lmkABafLwIWSKKtHsHpJ142yGuuiCYw=;
	b=c1hNJidrQznV84/AVrXNHkzKleHh5/cOvzyr6XyRSuOR+Li4gTUtBkz1kbQBGvc0EF+J
	 EdZjiI0eypMrMtc8fhKbKrrwzokxxfXUwPPtCbINEvBPF/rwgqV7FJobt65AwczDSMT9D
	 67E8A/0vHjKrkI/4DqeKy+BLGXdccw3vM6TBSgRc78Rxd76zvL64CQaHkkCb+98rpS4BV
	 C/4hLD+krbfYgZdFvELzW1sAanClUJyuNIzdZJecZURh433EFxzQGj0zztvXpZbrb0U3R
	 2NcB7D6gG20qbqOit1a/jTB0COCOOr0olJovVaRdoVUET8ASW3rQzX94mAkW9YtHgwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmss.chinamobile.com;
	spf=pass smtp.mailfrom=cmss.chinamobile.com;
	dkim=pass header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=iDI3Cirj;
	arc=none smtp.remote-ip=111.22.67.135
Received: from cmccmta2.chinamobile.com (cmccmta2.chinamobile.com [111.22.67.135])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0BA2B606A33B;
	Wed, 16 Dec 2026 02:54:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0BA2B606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=iDI3Cirj
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=iDI3CirjjPpWb7q6XXBNnbXZBuBD1IDd0nrExFvozxZFEXofk0LLD7YDGipP/wV24odOs6Xn5JBtC
	 bBSGzXIHQGvVWv1/5b+ed9XMoIDB5V7NNRE9h83ewB9RX64PklTZJxt2zCcgTpTtRUzbpM7DhD6Bhd
	 66GvCITI1iT5cblQ=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app07-12007 (RichMail) with SMTP id 2ee76b21fd7472c-0d86c;
	Wed, 16 Dec 2026 10:54:49 +0800 (CST)
X-RM-TRANSID:2ee76b21fd7472c-0d86c
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from desktop-c950f82eaac8410e-20260515094303939 (unknown[36.213.156.70])
	by rmsmtp-syy-appsvr04-12004 (RichMail) with SMTP id 2ee46b21fd766b9-27b35;
	Wed, 16 Dec 2026 10:54:49 +0800 (CST)
X-RM-TRANSID:2ee46b21fd766b9-27b35
From: Mingbing Zhai <zhaimingbing@cmss.chinamobile.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Mingbing Zhai <zhaimingbing@cmss.chinamobile.com>,
	Neill Kapron <nkapron@google.com>,
	CJ <firefly0158@163.com>,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] usb: gadget: f_hid: reject a report_length of zero
Date: Wed, 16 Dec 2026 10:54:46 +0800
Message-ID: <20261216025447.1709-1-zhaimingbing@cmss.chinamobile.com>
X-Mailer: git-send-email 2.53.0.windows.1
In-Reply-To: <2026121528-unlimited-unmoral-0292@gregkh>
References: <2026121528-unlimited-unmoral-0292@gregkh>
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Tue, Dec 15, 2026, Greg Kroah-Hartman wrote:
> So why should we take this? Have you hit this in real systems with real
> userspace configurations?

No, only a syzbot report:
https://lore.kernel.org/linux-usb/6a6cd7bd.1aa927e4.17d4bf.0004.GAE@google.com/

and someone reproduced it on v7.3-rc1 with a plain configfs setup:
https://lore.kernel.org/linux-usb/79ccbb66.77bd.1a09efa4d1a.Coremail.firefly0158@163.com/

Neither of them writes report_length at all: the attribute has no
default, so it stays 0 from kzalloc unless set explicitly, and
binding then hits the WARN.

The patch can shrink to ~9 lines (a lower-bound argument for
F_HID_OPT()) and default report_length to 64, the legacy g_hid
value.

Should I send a v2?



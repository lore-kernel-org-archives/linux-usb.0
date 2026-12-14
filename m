Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797214371;
	b=KA+B+jTrDm5yJPveWkqK7yPEmI739NjmKwUEOar+og4Gk62v9hzQHpvZn0glpRlur6W7
	 fGtzy/yaIUzt5yYUp9gz4L9zu4o6Jos5v1YePWlSZAz9hV7r3nEzkOwZLn2n5QvfPVelU
	 Bbd6dN+C77+7XnycNMv0EzDA0cdLj0bWgtt0aKB4KQdwI6jC4d2baKznUzxeHYIZdezxf
	 SznyQb+5Kkk6pewSej5KQFCGoXCqIT20f5qO6Z6SPSgDs+nLjGA5ZhIeNof/jJcqEoVwN
	 xhIkvA4Pk4F7Oe0IrxGkBRp8EuK2c2NnAPBkis0Oa/NIL63RTNRxhj/zZeOqkKoP9pQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797214371;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=6zd6VSg9YHoI8Fm5XW+0YTr53ycI1aU2rzkMXYZsra4=;
	b=nrupwJ0tpOf673eqRKwlHV1H9gAWiEUwes1bQpNV90NKoup5iK0mO09Pn7vH3hDc+C9X
	 J+cq/WXNKb27ympJFcbLASZL54QW6FLfjmlm6U70xfnoUj0uAS7MNO5Oi876ZLXvDthyg
	 E49l9wkG9gw3+gwslqGmGvAIYhO4n8i9viXfSvOBZvQcfZnZxh64ZEvf8ByqBf3nOmZwD
	 gGFGE5wj0tSN1pasX6lZsaZz4UgVndjD7UeZy/pQI8wNECZIg3uUgmyW7S/maYhxjsCAH
	 jr3qNAdKC2T+pj3zarT6xglQk0w7vkmqwhpMOMD+ALOnbBC8HHn4nyqsp1Xm4vLoUMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rowland.harvard.edu;
	spf=fail smtp.mailfrom=g.harvard.edu;
	dkim=pass header.d=rowland.harvard.edu header.i=@rowland.harvard.edu header.a=rsa-sha256 header.s=google header.b=KMLOZF3A;
	arc=none smtp.remote-ip=209.85.222.182
Received: from mail-qk1-f182.google.com (mail-qk1-f182.google.com [209.85.222.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67D36606A327
	for <linux-usb@vger.kernel.org>; Mon, 14 Dec 2026 02:12:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67D36606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rowland.harvard.edu
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=g.harvard.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=rowland.harvard.edu header.i=@rowland.harvard.edu header.a=rsa-sha256 header.s=google header.b=KMLOZF3A
Received: by mail-qk1-f182.google.com with SMTP id af79cd13be357-94c649bfee7so43188385a.0
        for <linux-usb@vger.kernel.org>; Sun, 13 Dec 2026 18:12:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=rowland.harvard.edu; s=google; t=1797214370; x=1797819170; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=6zd6VSg9YHoI8Fm5XW+0YTr53ycI1aU2rzkMXYZsra4=;
        b=KMLOZF3Atg+GOJ6o2s1nzkAKyBfRev3LSTaT+ExAFFJAyi2QcgwyJGGRjLiSohveV6
         Ot62sDvI3E0Vv1yd51bnftNTZ8R9zkmUvqOCSZQibpuqUYn5bH2TDciVwrVMgiboF7FF
         POx+HmNVDlSdA8wQ2WxEVHvq6K6iMwA+K9OL0rsDs79wHP6iNYBa4eA+SChKsX/NQXRk
         UeMoqSf0cA6rNtE31dfO6T0KrGfT+WAZQwLnwHRjBE11k85yODTVahs7qFkqQEI3c+3+
         Ud16tJpPV+Rnt1QeCJMuuGvjsTY+AMDk7+b5ftCBgA9wHh7g4qiwgoLgO/rC7dePD3IL
         BdNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797214370; x=1797819170;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=6zd6VSg9YHoI8Fm5XW+0YTr53ycI1aU2rzkMXYZsra4=;
        b=EbV9QC74AbR5uI5MqVariT5Feo1xBHMcOyQ/LTzcDmoYE9p5np4fcsrQK/4wNZD+nb
         GkKBGGPYqX8EUSdZ+UBIfHuV/BSfe6ixeAUki/gUkjXdkaUGfXOMn4j9alf7vRptpZHo
         CkVU/773CTzZxSCCkdx/jxS6UbssHotlxLPBo+gPK/VY3YLLYzE//nKDUmHt1vT0iPdl
         UqgQ3wcQxjVBCkZFKrShA4/oiQ6zl7LqCryPUfX6OhlKMsGQ4oLaBRGUz9BN8/D8NBnn
         zYHUgSl61fKSk1ntLcMLQPEqSNbLXazUcB4iLZOsgnwQlUao76WdJ9l8I6FKe4xqXXD4
         Undw==
X-Forwarded-Encrypted: i=1; AL+hErFvdDzJxV/PwPf1P6CsN7WiC03c90T1dd6FburJwhOuU7WdesjHxOzb9a7kqo4cu//uwIxZqbGmO6w=@vger.kernel.org
X-Gm-Message-State: APuU4Z+X6Xt/sQl9joiOIud/HyQupcqtUK5OBOhIFORSAZe5rr6ITnsi
	x0pJh7PTP9JUhO5N8//PR3g8BJbXMckiwSP0VCh7+uwk2Be63gTxwtLdBNoytDmXqA==
X-Gm-Gg: AZFdTZeTev6IfYHHVooCWgwzAxbS4bVwNqD6gglx0f7TiU8Mk+a0U0+D7JJCHxGXjGG
	mRq6Dsbek9KPWfI3eMSebnwnnGLxw+pUltAROwfZ/FoKNs++zh1IennUyi2OjdENedCrvnpUTog
	3wQEF9my4j2q1S2j/LwyAQE8KwGrksZDK/J3DbjxzQTLdCCxzW+z26eymMKIvN0pULKaMzfA4ea
	DCCTo/vlIDapLNPATVNujShp/TGpvxGLfTiwEe76QouCZASNfFjih/A7ZYY36jKoEQpeHcepy6+
	EHGGDhsMlRGUcn5AnwGe+un+zKWjnaJCyAwtl6vKKenxh1Ilr6uX8TXtyu1FCMY6scc7Nl0cvmc
	oGCJjMPNQvuDfvpzc3WhHTHo8Mhvik1rFH/Nbx7ag8C7OzpVZX78wm/JDWG6Od14OE8z+GTJdRF
	UKjIwkqlL1wn/hyyMLFYfgTwYL6Wa11oh3Nla8PfPPsQLDeR/Mm+7+18athKY7TgbwCCurJV0T7
	z4ffprVENzZVEl/Rh1y7+zqGOyW1cskoOE56L2MUWXdgXZ9IzgHMy3063a9Upt7WNxWH2n4eF9w
	jKvtrHFyd97FD4buKD8dLMudpPd3opAWz4eFbLfcocH9WO7ZVQTu
X-Received: by 2002:a05:620a:288e:b0:93b:eb9a:ca47 with SMTP id af79cd13be357-94b00234237mr1059753385a.31.1797214370221;
        Sun, 13 Dec 2026 18:12:50 -0800 (PST)
Received: from rowland.harvard.edu ([2601:19b:d00:161a::9a34])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94c2e4bd112sm281569085a.25.2026.12.13.18.12.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 18:12:49 -0800 (PST)
Date: Sun, 13 Dec 2026 21:12:46 -0500
From: Alan Stern <stern@rowland.harvard.edu>
To: =?utf-8?B?VG9tw6HFoSBQcm9jaMOhemth?= <tomas.prochazka1884@seznam.cz>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Michal Pecio <michal.pecio@gmail.com>,
	Nikhil Solanke <nikhilsolanke5@gmail.com>,
	Ishaan Dandekar <ishaan.dandekar@gmail.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>, linux-usb@vger.kernel.org,
	linux-doc@vger.kernel.org
Subject: Re: [PATCH 1/2] USB: core: add USB_QUIRK_STRINGS_BEFORE_CONFIG
Message-ID: <f9c4c1a5-a43e-43e5-a03d-fe6d73ed9c85@rowland.harvard.edu>
References: <20261214011221.850592-1-tomas.prochazka1884@seznam.cz>
 <20261214011221.850592-2-tomas.prochazka1884@seznam.cz>
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261214011221.850592-2-tomas.prochazka1884@seznam.cz>

On Mon, Dec 14, 2026 at 02:12:20AM +0100, Tomáš Procházka wrote:
> usb_enumerate_device() reads the configuration descriptors first and the
> manufacturer, product and serial number strings after them, meaning that
> a string descriptor is the last descriptor the device is asked for
> before SET_CONFIGURATION. Some game pads choose their operating mode
> based on how the host enumerates them, and end up in a mode with
> different features in that case. For example, ShanWan gamepads
> (2563:0575) end up in a HID-only mode without rumble support instead of
> Xbox 360 mode.
> 
> Add a quirk that makes usb_enumerate_device() read the strings before
> the configuration descriptors instead. The same requests are sent, only
> in a different order, so nothing else changes for these devices: the
> strings are still available during enumeration and when the "add" uevent
> is sent.
> 
> Of the three standard strings, Windows 11 reads only the product string
> before SET_CONFIGURATION, but follows it up by reading the device and
> configuration descriptors again, meaning a string descriptor isn't the
> last descriptor read before SET_CONFIGURATION there either.

Instead of adding a new quirk flag, would it be better simply to read 
the strings first always, for all devices?  Would this have a bad effect 
on any devices?

Alan Stern

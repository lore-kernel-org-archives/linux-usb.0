Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797211321;
	b=hGzb4nJTcxEkw0PaLZlKo2JS1tLx0lJYoYj3NE/2JOWkoexZz3oteGDraCpFfVBtRF5Y
	 /cTN4E5JwkbkHld3ShmTG2ke00/DhyLJwd+SCOM4yFxQhbwqBM33Di7qS1G2sbpgAbzpE
	 JNOb/OlI2GSo+qV04fPVe8WZc4JUDcbAKJRibZo+apas/v8YJ827CUcAcpaWJFtL2qZt9
	 RZJ3VxfTrxM/Oc/M78Ma23jbre9eM9ZZhObiKuGVHwu6mgyggkYkzZH5WB5EBPoYV753l
	 hOinYc23PJ3ARpwFW0HUS2qXRDDch/v02F1jBATkoBstjFeEdtJeup+2ct8QQZQXafg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797211321;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/icT4JZlPSp+B0AlXOi4/exFVd2zQYUuE0AzaKpHR0A=;
	b=xlcucxeFQuqFoXGOuJqC+dNzKLyF7GhW04q3fZXG7H4j01ebWGbCGsSsiiF/BXutrVOR
	 RJBtzk8UfebEB3NXEyjTY1OLQbMYdZw8QoGswj6Xj/cq4qpRilR0PfaKYHnzKvslI1Kwc
	 ODNqGZYGuRtBRNNRaL723GtKHA4Kt1bPHZrGi3mzui5ni2ffgms4YvayH4xaQVtnCGPSX
	 jh3mDz6EL55eT4WKiOrGorFFinhe8BATVLkGOWu1N7gIX+uI0jRFRYxP+ymhP1HB6pokr
	 Nyn7oFZJ5P5otQSjOY9Yqbi8rUf26B4Yc+H/HeXNxwQP4Q8s73IQYQRT1v+X3qjcP0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wN4qbY9L;
	arc=none smtp.remote-ip=209.85.222.172
Received: from mail-qk1-f172.google.com (mail-qk1-f172.google.com [209.85.222.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4184D606A327
	for <linux-usb@vger.kernel.org>; Mon, 14 Dec 2026 01:22:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4184D606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wN4qbY9L
Received: by mail-qk1-f172.google.com with SMTP id af79cd13be357-94b04b8f967so98899485a.1
        for <linux-usb@vger.kernel.org>; Sun, 13 Dec 2026 17:22:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797211320; x=1797816120; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/icT4JZlPSp+B0AlXOi4/exFVd2zQYUuE0AzaKpHR0A=;
        b=wN4qbY9LvyloEAXPznoAx29tBCaWXE26bSe94r0YhPfiGBWAUxE4ZzeicRnPd26JbD
         vnsxftA03i3rMhAMFyOvYH8mbiReHVO/pjjd6PzTeFtfBvN4Av+J/bE9NOodnG/PvOHv
         UNgb2KUhX8D7glgLLhdrlR5yk3aJobvlDxs5h4CvfkteJXDvCCDJE35PB193Lkxjxrp5
         Y1j8Q1VMGIliRrahXK6EizAQDwuyHwsBBk9XdXwh+Dsu/FPXXROvKBKuzKub5oGjc8A4
         HCWQai3Zq8ODIzt9UsKm4US5+ANIMUrk0OMF39wKTx6nTyQ3WrGe+FF9TSZ4jK4rIImA
         4Sjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797211320; x=1797816120;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/icT4JZlPSp+B0AlXOi4/exFVd2zQYUuE0AzaKpHR0A=;
        b=DNreWdPZ8VWJVUu/3uVPRirkunOu/FtBiWp0IAn6WwBNyDHQyhBOMjlOmWV8Gialt/
         9vuy14tykpD0vcMQjRGQlvMEl9ddw4NKS0lmbx15ELIezzuYyGCVmtBjpIgd9V5Z4pHy
         EIanKjtVTBYaYYZjNUpfju5m1RVAz2ghBEDkFedbd9BvBfjwyyBpXEziu8NL3YlmGBL4
         AnKwkxfDzU8Iy7okkEGU1kqd6R4ne9OdlzEJqXgpLMDsM3wjkS12y/i/2Ejjx6ljr8lT
         YRQpzQLSKj4AYtCW/F+BCxJ+daY9qiyGZIZvyF2n7m7CxL6sDcPg9pOFqIO3+aG3+nv8
         s+wA==
X-Gm-Message-State: APuU4Z9nK4PS2w2HCHkPHKD8pznSAQUf6fqFLuigKQlOrIZMps4+sBmf
	UGj4mbWEMqKCGX2/XWGITQm+cKfenppPIS2AcYY4C4dHLzFJ80PQKz2QLY1CV1x0Irk=
X-Gm-Gg: AZFdTZdStcIcYbBGNG+FYelAE7jUqxlDq9jYAkhmC+qI6TZh6V3rsmR2ACeoN7dIavf
	JyT0FM33MAkV25CmWyFUsSu8GDn0Sp2DIV6KSKdg1h9iKnQTZSsgTKnpI9MkJKO11Rt5vPpSbVX
	vzKPJH2cnshJ8xbzqnVdnySN7lElNHGfuVbSM4EVI3isTp8g5TzD1PifUkOXtFwh2qyHz+R1rx1
	ukXV+F4IcF74aZG23jvPe4EIHu5OK5gsksWHklLUT+L/WfMLL6SO4Pi3zr6B64OHv72lNjXQfZe
	gtRn0kSbTXZaSe6XKPl0pEACHAWcGc4XEA4WvMuU5K36FOsa8FC/+2Yipx2VRVK2S67F5i/WdVL
	+JDzdJYzL3GgFeWAU99YKgb2fCGlDzRpRpASde4El1XvecmO7NsFEys0Am9HgkEQTqe9vjr7hgE
	iOKFnX7ARC9qTEZ+m994aiepBaIS14q9fj/hL7/MMyCh/i7lDnhU5yqFyjj4F5GBhntFsnnsekQ
	7FkivLmmdU4urjyUVk0R1aOSVqLvLoZAJhySPW2KTeN9az2Iyg6QL3jyCFOTrqIlDZ7EY8znixe
	oycQlvJ+vvjoFlKxgdAEnlL/X3ZYtONpry2hqrZsBfywmWLH
X-Received: by 2002:a05:620a:4726:b0:94c:8faf:fe1 with SMTP id af79cd13be357-94c8faf12dfmr489839385a.63.1797211320201;
        Sun, 13 Dec 2026 17:22:00 -0800 (PST)
Received: from [192.168.1.210] ([2600:4040:5e20:f100:d5ce:3ac3:9873:c6a3])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94c2e4c00b6sm273113285a.28.2026.12.13.17.21.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 17:21:59 -0800 (PST)
From: "Adam W. Willis" <return.of.octobot@gmail.com>
To: Thinh.Nguyen@synopsys.com
Cc: linux-usb@vger.kernel.org,
	gregkh@linuxfoundation.org,
	konradybcio@kernel.org,
	sashiko-reviews@lists.linux.dev
Subject: Re: [PATCH v2] usb: dwc3: gadget: Don't let error recovery race with suspend
Date: Sun, 13 Dec 2026 20:21:04 -0500
Message-ID: <20261214012104.2171729-1-return.of.octobot@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <sashiko-outbox-267555@kernel.org>
References: <20261214004703.2160692-1-return.of.octobot@gmail.com> <sashiko-outbox-267555@kernel.org>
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

On Mon, Dec 14, 2026 at 01:03:28AM +0000, sashiko-bot@kernel.org wrote:
> - [High] usb: dwc3: err_recovery_work() can still race with system
>   suspend teardown

Right. This only covers runtime suspend. Around system suspend the runtime
status stays active, and the shared interrupt can still queue the work
after dwc3_gadget_suspend() has returned. That window is there without the
patch as well, but the patch doesn't close it.

> - [Medium] usb: dwc3: -EACCES in dwc3_pm_resume() marks controller
>   DWC3_ERR_UNRECOVERABLE

Valid, and new in v2.

> - [Medium] usb: dwc3: work_pending() check triggers duplicate recovery
>   on pre-halt IRQs

A work item that is queued again already runs a second recovery today, so
I don't think this one changes behaviour.

I sent v2 too quickly. Thinh, before I respin: which shape would you
prefer here? Holding a PM reference in the work as in this patch,
cancelling the work from suspend, or not scheduling a recovery once the
disconnect has been seen?

Thanks,
Adam


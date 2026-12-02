Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796227713;
	b=u2pa32nMEX5u9fqrvKSQE1ZIpagdNvYAclMEJ53OFL6J6VVwbe2b5+J9OHR9iLSXNRGF
	 RzvXPagKlfGuq+hLtv1/ZmBnhtJmS7U72V1HGNgKm0vFtco4LQ69x+Eod2mUr9fySDXFO
	 aqTsjI7Nus/e8WYdrKRQdzCn2R5VO0X9Q0+G31hNza19a8y3uZxrb5q8BNMclxFLhpoRz
	 ipu81RlGJis5b7Z0/hEVTwNToeazhmPSNuMj1unwoRq04mhqzkVg0NOcOuA2o+9LzZJi9
	 IDHGJ9ovVgATIbbnjQHKq3g6sBbdwJarsZOCtM9RX5PLHDPji45Aic1GgkkRN08isgA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796227713;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=3Q1mHRHkM8YIrZZiKrWUQC3sjfK724kTT72usmo4t8A=;
	b=E55R0kUZFz/4IfRZFM2dqyWvmsBghEgwd3XZujFbtzn/41amJviNi6mcTV2GBOUVFNgd
	 bmZPA/xTUB3V44fA0pFFGi+v6/gk4JbbHBTiD0Wvv3jVF+e7sfexH9aaeI8hEel1OxtYo
	 YL0t/J8vtOQVR75ELQTmlYR7KigS64xVKLwjkNNLSL6bPfIx+bk78xXiiyTMidlDUlaG1
	 yfBrIQ2n3QXvIrfcuGd0Z5ch+E1HdZIZ2SPDqBpPsf2HoVbwf0o4odJxho9nDH+y86u8Z
	 eWX51iMFe3aU8xnEc03xZh/Nl52AeW0Ki1tHfmu3coA/XlEPGoff4D4E+jLbrVqWgPQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GmJiM6IT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CAAD606A322
	for <linux-usb@vger.kernel.org>; Wed,  2 Dec 2026 16:08:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7CAAD606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GmJiM6IT
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4ac109a8a12so7914942f8f.3
        for <linux-usb@vger.kernel.org>; Wed, 02 Dec 2026 08:08:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796227712; cv=none;
        d=google.com; s=arc-20260327;
        b=CB+siIh5Kkw5iA0lyuUi6GvkoGBAhrDRJNj8DKxWCTe15awyCeJtEp3NoC1GoCmXsv
         8V5u0qveh80GTGiRdKLklqggv4y179r0g988r10hiaSOrwLzWxXJQ21wmp3NAq3HaBOM
         XnVBf/Nub+B/eSZ/M87Eex3XfsrpWZduj59Ii//CTYyHGG6/BguN+EMUd0sN1Sahj+Z2
         qH9wq2/op0fy0AmtLzPU28E+taCNztEWIZ1rPUqqV9SIio5ZatIKqccBtvjzq2tk6jc3
         q9cSc7qAy/r2ykjLHBx1bKRrPxas+MhaEghoKTGah2vGkU5lDPmU5MG1mafhlk0o7K8W
         xbEg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=3Q1mHRHkM8YIrZZiKrWUQC3sjfK724kTT72usmo4t8A=;
        fh=xZZS7BdmdzV32Nns7oPyv6Qu0SCWGydMrtDSc6gKJbQ=;
        b=ZUggdvgqXgH+ZjWL1N8jm3Oml+8CyinMp2YkBmsVrhyk3dxK5pAEFcWhTd1nU/AyL8
         vhTw0TuRIXckjwUuEVjZr7LdUJ1gt5v9wHL2DBRF5MSy2Ty4CkEO55gNqiYae4Mw+knr
         k7SCWyQNmSjx1yVb0DWuOmRCqG2g3uoTLFwZvOVBHrqROj5wZjXENXwPnK4opEBYSC4Z
         qm+CY+OJY9BmMrSs7/pWzooeKbyHuqQ5qkLNwY5AUpE4z0zhubxbk+PDPL4//Bpw2rMb
         7eg4op4sH0Fkm945pcEi7GKBJQIYK4VFLyL4bUez1KQ/TdO0OftudYuwouUBMLKXESuF
         FIiA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796227712; x=1796832512; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3Q1mHRHkM8YIrZZiKrWUQC3sjfK724kTT72usmo4t8A=;
        b=GmJiM6ITodApDw2OPlxGHBvX+sWhJUKoOyCsPeWMR29wbhS8Y5EoLIezBCm+uJ2Pam
         lVtitaOvJDYoe1MG/WhF8XFWFXZfwqA39koTPf2J5iLq//4eW0xObPfgvV2FjGQhv3ZP
         oIvax+XSwA71Fkze3tdWn0xxsucWXZZq0GcfrRsV2aWpl/1s1LkCRnQiFIdICk8LKH0O
         b4EfGn9CmXabRumcjPeRSUhMHKhRhbqIJkT2o3b6VvQahXn32ClTqlYO1DEq155fXQjV
         ZJtf37LJNmji56VsI7dXcRL9heUMc36Sxb9eF/ed+ShJDHsomBu1DlnWaVJTNtGyA3i6
         E3wQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796227712; x=1796832512;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=3Q1mHRHkM8YIrZZiKrWUQC3sjfK724kTT72usmo4t8A=;
        b=YfYn6nt5aAz5FbBSl+O7gPspRdRYW7ANwRshuQs/kIdvVsSr3C0zKgVeEu3P4FDKH/
         G+NUFwUraasnRyRdx638VlpauHRvUSe90V0q8mDtWtfEBEfffb20zL/WgZgDhDm5hwqo
         KFUygr44tEv13I8PAaD2GMEmgkwPHXdZcedIjfQOX+XXIUkE6/5OWrmJ+2zSRv5b1oDu
         7vmyJhdxTNtoxCBK8Eg5kfWCYZizdmz+zu/15vMM2TO3TXwCUKlsmGJnddJ7WajDC7+j
         VWfy6cQPADVZAEF2qXs6easf0oIAAta7oZ3ce0C+zjQfdUGBipGDveug2MtHxm9z4Jqc
         xGsw==
X-Gm-Message-State: APuU4Z/4ljQxm8m1aWHIiYYHuyZI7N3n0XMA3YnY0n8huIdeqNlCEekQ
	LxjaholaRCMsCSa5jPXp9KTbK3HCcc1g7WOLYOTZMXMjl7YmmXpZ+S2mpRVIJg7NN2ujdHGPBId
	aJRB4YnhrJhVO85LdgFsOzvqBoHjAworvVuvWSvmjrw==
X-Gm-Gg: AZFdTZfg8Mn7RGbwrkUBuZmdN+a+o/ejUM7LxMWz487s5EeyC+o7O0vlHJhx9TOwEWu
	2SRdctl2QEfb9e1krjRrMLA36FfbokKglFr775bNJyg89H/QsGUy0XPcMbCSwFuiEfOFDvNzXlH
	HSdOQXQpdMjtvyPH/um5/dRy1ib3Q01rfJv6AsmzX2pou4MWCb502Sccp0XWhV+OZu2qUK+DaHF
	k5OKB7RZ0fR+oECObSrJC7cD3Wj5iPRTZWo7KIukdpS2o2BvhAvycDsQXJbNmzt98++wklq+HiC
	C3vHSWgPWfSMygYX/Cp1Q5tooUnnsF/ZdiFonDhdlx1MrRw2o1rDcxfzdbsSOvD7H8spPRZspEH
	FGQe73rFMus7tRHY85r10VzudL/qVUN4zqTgHPyrdDR612zzn/VKE+XXjBMQ=
X-Received: by 2002:a05:6000:2997:10b0:4a4:d03b:ef34 with SMTP id
 ffacd0b85a97d-4abb0e46a3bmr63361877f8f.17.1796227711749; Wed, 02 Dec 2026
 08:08:31 -0800 (PST)
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202153345.165581-1-loreferro01@gmail.com> <sashiko-outbox-246151@kernel.org>
In-Reply-To: <sashiko-outbox-246151@kernel.org>
From: lorenzo ferrari <loreferro01@gmail.com>
Date: Wed, 2 Dec 2026 17:08:20 +0100
X-Gm-Features: Aa3M54pEnEll_h50dd4Mg7kNiihgvhvV-F-PSsuqUGvfQkintzRnn2zx4_WRVus
Message-ID: <CABA5Sf4Ur6gj35k-N3rs=uB0kay8O+yyXZBAqLNjktbsorVYNA@mail.gmail.com>
Subject: Re: [PATCH] usb: phy: Link consumers to the PHY device in the devm helpers
To: sashiko-reviews@lists.linux.dev, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Wed, 2 Dec 2026, sashiko-bot@kernel.org wrote:
> - [High] usb: phy: self-deadlock on unbind or probe error via
>   usb_phy_link_consumer()

Confirmed. I reproduced it in QEMU with a consumer that registers its
own usb_phy_generic in probe() and unregisters it in remove(), as
mtk_musb_probe() and sunxi_musb_probe() do: unbinding the consumer now
hangs in device_links_unbind_consumers(), waiting for its own device
lock.

> - [High] usb: phy: broken managed link to phy_class device in
>   usb_phy_link_consumer()

Right as far as I can tell from the code: on Tegra the usb_phy device
is a generic PHY class device that is never bound through the driver
core, so the managed link starts DORMANT.

Greg, please drop this patch. A managed device link in the generic devm
helpers is not safe for consumers that own their PHY device. I will
rework the fix and send a v2.

Thanks,
Lorenzo

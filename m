Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796979760;
	b=CadCWXXxvgwqZsisoQJOUUaL+ZmHEjKprwYdYcKHVmO1CcUvfJ/ZhjBzLi81OUpy82o7
	 d/j4spgkvzZ+5OcUqzkeQKd9zXgeybsy0W7ByMLY5NIR7h1Sv5PX77eCPT6t6Do56Hqwk
	 XmFMO7tWJbqE5DsadAriXL46lOSqNIlfrnzRISl3UniQ0Q+W+zuFu3d23eBaVOHGkWOpJ
	 JKj0+aSMkjrm9GPG8ChtL5FnBvBD59qwhkI54c32pkFLOtWZBKOxZBKK8rwqWf5iNf5Bz
	 2hN+CK8oL9X+HveIAYM98wj1soSqwt0oO8RvxVsgK/jW6nsYTxiVFWYLXpuSFrekPeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796979760;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=o0YVcEUcoL/0lcWlZKlNl8QdULoNMatsfZujtLvDJUE=;
	b=PZ8Gp/9JUfyjIOurggizQqD3EH00p9YV0OUpgrEumD7djeZHvOgGfOrvzHYv/1p3kO/P
	 03CP7kHGowHF+5Cu6YmPz/HDc6SMO68XSUFEu7i+e+pE2CISBdPFfKVxopHmpYEmLpkzA
	 fWyZa9HItC91RfrvNNX7JVF7fOq9sm5t4wNTqWCzuFb2x0wnnuU6/2KY9d682NFUtCUuI
	 LMM1k1Hj8JizmQuTeVc2f981tScgV/E3SnA3csG0aoW+RWc+SBJzGQTj4ZI/fmRQNPLs1
	 BArPM3NGIpEnAzFjpH+q/pL79nhEWFuyK4ilWPjlgVEX5UH2ryzFG+HwGC5GHrP+IMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tM8Mnq2d;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85455606A697
	for <linux-usb@vger.kernel.org>; Fri, 11 Dec 2026 09:02:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85455606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tM8Mnq2d
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bb6adaf0f1so5227045e9.0
        for <linux-usb@vger.kernel.org>; Fri, 11 Dec 2026 01:02:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796979759; x=1797584559; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=o0YVcEUcoL/0lcWlZKlNl8QdULoNMatsfZujtLvDJUE=;
        b=tM8Mnq2dK/gzniQBOz1Lbhl3EX/7AU/47dMQI+rVqg5Aop8R777NLD9XsodKF8Cn7S
         dzEzvi8gy/EWu1D62QMehnbvR+Ms3pSmJqAe8IRnasKpHZsgKVrhxWL/AYdJE7GyOAc9
         2grnA+Zj09MMHSmpHiAOUIPhy4TfOVHQVLwWFSYp8IA2bNFFYk3UvD5lHEED5MsYvXMH
         oleB8Fv/DDe3EqpG2XfpnmX/p8O/vfy5Vo07z7Y7g3FPushw6Tisf+9s5g6AInutw8Tk
         7uyGMUoklPUkCP5HAkTwIrzYRDlVJoU4MQxebQ1suP86dWO4OLDY5fkpH6KTOs0OUb1Y
         i4GA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796979759; x=1797584559;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=o0YVcEUcoL/0lcWlZKlNl8QdULoNMatsfZujtLvDJUE=;
        b=i70mx5KGB/N3DJR4WVXCFK1AgPS4API+udmoXr8Z2zeSW3qD8IhCQ7ycoccRqZdoKX
         ZTtMeDD8lKgwVTjCN4I7eZP8o1gGc8gV/TeiYgdQCgbAGuCmOrVXbJGInWbncrTCjfEr
         vMn9mycnFnx5NS29jYnfSZWwobsvTa3ryWACIqBUZ+uHV82VHZ9xuT5lOYqEv71TX4OI
         EvaqMb3ZNMl1pkT9m2r50EcfcLijYwmXKrDHOfI/r/Fyiyj6WsJPJHxZfqg7Glx6bPPb
         GD5nEUujfu9KYyARA9Bgi2oCDrNbgqnY8TIw9CbA2d93dPKXMPWHfOwruJBGgk6UHA+1
         vlEA==
X-Forwarded-Encrypted: i=1; AL+hErGJW8JM4GgCPWl3nXmgXtZPGPorFoCDX8HWTiGn/7fLneJkXPyUAaszfhid/mBbyMEYyzAA3r/WuNA=@vger.kernel.org
X-Gm-Message-State: APuU4Z/p33GHDL3qDQ8m2rRrb2HgSX4NQQShg+X81ElfvbwjkX5WyJZX
	3BSWJ39Z24W7LGHbxx8FKCnknb3cNPTFJHEbWJsMH0R73dNguj0WwOdt
X-Gm-Gg: AZFdTZcYa6am1M+Sd+oVWspK90vZRJqxSqNbtPPNiKXf6RNdTb6S5HMAyFffuPM1BeA
	KMmS6F31E7mOVDXgt4JgWAUyYrzmTCkJVqrA+DJP/RwpBRK8V/NuD0/tCJdLvGlf9FHMJeDCRVc
	fOkQ2aUQ4gwZDUbCxZyquWS3hMRN5pF1GuRxM8NvIOsKc9udfjlmbNh6yTU1ghhOk2r4kbZDrOa
	TwfrkFgGa92ZjAohr6qN5Q6Kqtx0juAFH+QzBSUcu2R6ZJNZGE7865uxPsS+ETV/Hew+8e62EKw
	DCyKVde3hWZ1v3waAGnUaWwjrg0lm+/BRbTdwNj6emFvUcqyu4wh4g82E4H0MrcJkFcxJPIUf9A
	jnGDzzDgOfblYBEqw4M6Jls5hmWUUQD7j3TUmZ4AoLPlHtxnPbPdzD1Jsr/JdB16aIAvmsgPZgA
	PcOXNR1OdVxKwl8OSXm6PtPxAIr3hYklD1jnyLG/1AVrOIzrzXdbgUA68B5VMYMhDAa7iALq3yr
	GO8+70hOPJsERIorWA+KeIZaavObWBjToBdt+71kBmRh3djMlDQ4LveSq93WqHXfqNpOm3KP4rh
	1rfiQGKd+7Veo9Hg/sHXJeWOjKXDb57ZhwRjJyOqDTIgsjpj1ojmQ5v53yOT64JhUM2tBqw/aYE
	XwPys0MoPfcyvplLyh++2fwrOcGAmJ5iHue2N/5bSaIs8C6enEVIJ
X-Received: by 2002:a05:600c:3b1f:b0:4a7:8fe8:130c with SMTP id 5b1f17b1804b1-4bc27a3f11emr34156315e9.28.1796979758694;
        Fri, 11 Dec 2026 01:02:38 -0800 (PST)
Received: from fedora.homenet.telecomitalia.it (host-79-29-251-162.business.telecomitalia.it. [79.29.251.162])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a460e3bsm32752315e9.0.2026.12.11.01.02.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 01:02:38 -0800 (PST)
From: Lorenzo Ferrari <loreferro01@gmail.com>
To: Bin Liu <b-liu@ti.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Rajan Yadav <rajanyadav0307@gmail.com>,
	linux-usb@vger.kernel.org
Subject: Re: [PATCH] usb: musb: mediatek: Release the usb_phy before unregistering it
Date: Fri, 11 Dec 2026 09:54:53 +0100
Message-ID: <20261211085453.13014-1-loreferro01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204092947.272427-1-loreferro01@gmail.com>
References: <20261204092947.272427-1-loreferro01@gmail.com>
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

Please ignore this one. I resent it on Dec 7 with a reworded commit
message and no code changes, but forgot to mark it as v2. Sorry for
the noise. The patch to consider is:

https://lore.kernel.org/all/20261207152217.23218-1-loreferro01@gmail.com/

Thanks,
Lorenzo

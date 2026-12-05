Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796475774;
	b=LSMz0gVKiBahoD/821nxLz/+HeAb519ARYTUpbOUZ64LB4VSwcCJtguUYbJYpE0Ly2hO
	 9B6NdylOx+LgottKVzPmcTxK7wwEKsTJ09QsgP/csPOvGWnU6FMrUINx8kNO+0Qu1RQUs
	 SjplyG8BdoRXy8mHYIUDSLcuL7D7Vw56fSe0gTm3mv8at1u51gaaWAa+PrzWVFB3zwS+B
	 1MKJRv1rnsX+aQ/7sQxA5AbIJp8y3opcmzcwBYau3NDx0RV9Ld6LfQ6GsqLxEZR3PkRmL
	 1/L7cC5tjLOGuPoFE1zKYRvDMoULfVlGb/YHtKLtUdIIRhpzLOjqHdJ3hkmppB1/WtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796475774;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=eM1JndQOVuasev0w5PZsRY5yv+2HYvinkHuoikjFec0=;
	b=DRWfPAlo1W79cuJCBLHnsG+lr4SEDcJSZ9Xo5nnGPUziYiQiw7/vOTQvx2XtozRM08Te
	 JH3T1+tdSvoihJIbtfT/kauX4qMndagC4uGs8aPLIIrmcHONQBkPP4/yPLuIqRO1qVJq/
	 AqJ4+nAIVikHYISwBp3UIZV39olmKbShYYsc2WEeDEGBH3JGd1N5odBmkPk3Zfe7X9aJt
	 +DiT+gqf4fLgvOnaWrIavwIAbfxJssawAzfJIkEvOxCvDxwDztu7L545frqZN4qT5OuDa
	 rdvonHpnFSocsRotFzRP55bPRCQbLcphshKzrHSJuEjWpEBE/5+ajjv7zm2oAo/MQwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yuzi.co;
	spf=pass smtp.mailfrom=yuzifovich.name;
	dkim=pass header.d=yuzi.co header.i=@yuzi.co header.a=rsa-sha256 header.s=google header.b=banE6ywd;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEB8B606A322
	for <linux-usb@vger.kernel.org>; Sat,  5 Dec 2026 13:02:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CEB8B606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=yuzi.co
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yuzifovich.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=yuzi.co header.i=@yuzi.co header.a=rsa-sha256 header.s=google header.b=banE6ywd
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-48dfc0421d9so1566070f8f.1
        for <linux-usb@vger.kernel.org>; Sat, 05 Dec 2026 05:02:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=yuzi.co; s=google; t=1796475772; x=1797080572; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eM1JndQOVuasev0w5PZsRY5yv+2HYvinkHuoikjFec0=;
        b=banE6ywdWGEV2I7DL/04/OO/6c+916rqmiqsaRUDEcXQs4UWCtMRlOzk/1PRu0ZqWC
         Ll9oQqFBMS78WSum5scM8T3M86FMo3NJ1TRI/Ll2UWkRlJwM43riCND96FkyfWlXsdbK
         tlSv13lzxpG2ahfUFBw0yuvk+P7s6Z2nx0Vl8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796475772; x=1797080572;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=eM1JndQOVuasev0w5PZsRY5yv+2HYvinkHuoikjFec0=;
        b=W2J1lmbyC+PjQ9qDAW2H3f8zLvASOZWLWfV46kVtjhKkiiZkeb4yg/nrIP58C2H0lr
         Do6+wyHFwzrh6nHPO3yyNz8awPqjKvKQREjMuyUf7tg6tG2k8Xfxt3pY8NbfXSrO4qJv
         hKEAM3H8pHdWKfJY1TMZRk3lOv4Ff1oElbMqHodoBBxxTiz4W+X4PfPmv4KZrCK6sYkk
         KjhBCFKfviqU6eDPgp7LYz5AoKuBD8/thHA0PRCkk90gkQJo5ZOcJBDz0ZUpjddndax+
         gbzTMaFMzxa5kp5wKpQwzxHUDkMNGCAF/bHJMDYioXBNDD/J2vFmD6A4nFXCDwxmB6ie
         jZtQ==
X-Forwarded-Encrypted: i=1; AL+hErHCYJv3rnIZ6GsGb07kI2RBb9IyB5rBR4On11ikd0iwU/8v89fpz74Gn/H4JFDbNS2WX+Po/B11qwY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGDNevOZMp9HZ8VA7VpJ6RYTgFQKhuYxK4O1lLoP6t6C8YCTp1B
	oiSyd+SGomBSEew7Af7/XsJ6zxhEh1LNsTiiAiktOrcOaHChjwJFEU4s7Bb6AdIaJFO6VDS+Yq9
	DXBvSXXLLVw==
X-Gm-Gg: AZFdTZcNHDJvyqO2WlFtNQ5q+FwxlupnDoeSomBKs8aFdMp7ZJgz35UI9ZMtRJyOrDi
	g+gYC3l9dX4lDm4hglCl8gokm96Ikne+M/b6UzMo78vnz7LAlAD/qFT+Cjm29PbPKZ59CHNepL/
	8vIYqKi06fj7dwX1L2dcINGwPvP279hNq8KiPo85o7vbECMS7/Sn70HqpjvPkPynbX3mm2d6D5f
	r3J/Ud8lYOrnj0eDJE7t2vy1ezdVPqQa8bLNez2osWkKPyrlq7Psqmco+e648uAzNnkjgh4dMsb
	ZmFPfUlyJqO2uXvchQVQAK7QKCfvRIBfzZkablg4oPdneTebQ9SK33tJQkmcGGM4BsLoVFtB4Di
	DyLzfe1i35j7Y4V0YMtbXh+HHQc4qWOTxS9iHn6A2v93puy5u7F75T581FW4p0jJnwfSctML/UO
	HxvCx+kW1vmhePuakNzoZh+WQE0NvqkeiLeD2l/0Om4k4IgcCtjF/iQwjS/qitR3vxam3/2IfPi
	Sljeg3T54dPbozkWnTdzuP3AjEyTtwyZivDl9lOkYIc2+8DEazKxfos4U5HhsaA2r8eQGWt1s70
	5zqyzW+7dze/jZBPjDwz0B44TPG9gv7AtcxN8kkmejyr9cY4NiZW74usOgOQnmwxgLz1n5uMyX4
	LH669ztALNiRLyRBmQlIvJNIvMybE4Dclec5F9pAxmSqbiGFngULm2UTR7uSBTIh3Y9vpKo2pNC
	jEmfFSd5z0wNmWMubk1NUJBA==
X-Received: by 2002:a05:6000:240f:b0:4ce:a021:2b5e with SMTP id ffacd0b85a97d-4d1ead4f8b9mr11015173f8f.38.1796475772334;
        Sat, 05 Dec 2026 05:02:52 -0800 (PST)
Received: from terra ([78.83.170.221])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17435daf3sm10907139f8f.49.2026.12.05.05.02.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 05:02:51 -0800 (PST)
From: Vadim Yuzifovich <vadim@yuzi.co>
To: sashiko-bot@kernel.org
Cc: Thinh.Nguyen@synopsys.com,
	gregkh@linuxfoundation.org,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	chenyou910331@gmail.com,
	inochiama@gmail.com,
	sophgo@lists.linux.dev
Subject: Re: [PATCH v3 1/3] usb: dwc2: gadget: restart descriptor DMA isochronous OUT endpoints after BNA
Date: Sat,  5 Dec 2026 15:02:50 +0200
Message-ID: <20261205130250.341855-1-vadim@yuzi.co>
X-Mailer: git-send-email 2.56.1.windows.1
In-Reply-To: <sashiko-outbox-243551@kernel.org>
References: <20261201142920.49830-1-vadim@yuzi.co> <20261201142920.49830-2-vadim@yuzi.co> <sashiko-outbox-243551@kernel.org>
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

On Tue, Dec 01, 2026 at 03:04:39PM +0000, sashiko-bot@kernel.org wrote:
> - [High] usb: dwc2: premature DAINTMSK unmasking in
>   dwc2_gadget_restart_isoc_out_ddma()
> - [Medium] usb: dwc2: synchronous request completion inside
>   dwc2_hsotg_ep_queue()

Both are right, and they have the same cause: the restart of a stopped
endpoint ran from dwc2_hsotg_ep_queue(). In v4 the queue call only
unmasks the endpoint. The core raises BNA again for the packet it
holds, or OUTTKNEPDIS for the next OUT token when it holds none, and
that handler restarts the endpoint in interrupt context. So no request
completes inside usb_ep_queue(), and the endpoint is never unmasked
while a giveback has the lock dropped outside the interrupt handler.

> - [High] usb: dwc2: infinite completion loop on stale DMADONE
>   descriptors after BNA

Also right. It needs the BNA without the XferCompl of the descriptor
before it, since XferCompl is handled first and refills the slot, which
is why it never showed on the board. v4 marks a descriptor host busy
again when its request is given back, so the loop stops at the first
descriptor the core has not written since.

> - [Medium] usb: dwc2: race with dwc2_hsotg_ep_disable() when dropping
>   lock on BNA giveback

Right as well. v4 has dwc2_hsotg_ep_disable() and
dwc2_hsotg_disconnect() bump a count in the endpoint, and every path
that dropped the lock for a giveback checks it afterwards and stops if
the endpoint was disabled meanwhile. A USBACTEP check, which I had
first, would miss an endpoint disabled and enabled again while the lock
was dropped.

On the SG2002, with a UAC1 stream from the host and a test hook that
holds back the function's requests: 100 rounds of starving the
endpoint, with 250 stops and 250 restarts, all from the interrupt
handler, and 200 interrupt holds of 3 to 40 ms with 304 restarts.
Capture went on after each, with no interrupt storm and no port reset.

Testing v4 also showed that an endpoint stopped with nothing queued
kept the held packet, and the packets that followed, at the head of
the shared Rx FIFO, so EP0 and bulk OUT stalled until a request came.
v4 NAKs the stopped endpoint and drops what it holds into a scratch
buffer, also when the endpoint is disabled. The details are in the v4
cover letter:

  https://lore.kernel.org/r/20261205130225.341741-1-vadim@yuzi.co

Vadim

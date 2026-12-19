Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797688171;
	b=i+ud+mJ94Rz3fWCUB15XNUY7snP1c/wwL2O+0mvTpD4BLCbCMm86cZs/Qy4se4VubKrj
	 +70iKOXHziAd/ys/EwTWwC+nnz5/5iC1TNyewy58EoaNbr8Pz73T8UBK3kgPLOsf9hot0
	 0/32GmBwReJX5XgljMVS3j0+v7wjZgfdp0hOw3DEONCOwB8A35zQ8AJojfwsHG2kx5giR
	 F+PpU57w6Q5HMvbSgZsgykEB8L2yr3xFwYuJtLLQC5eIjSr5ltgc7sTdyo+l9f2hkplAw
	 lVXYn9bhnl5blYP7gmS7OmykFul3ExxSsQDZuZovp6F0RdfPS4n0dh2P/cKUF5kUujg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797688171;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=MZIBxaAR5ynvxmqJNGM7VZZ8+Nx/yoFSzMoRXINNwMc=;
	b=GZfDJXdmL06353qCB9XrzEkGwjGETX4QZaSmbkpxoZSNsisgtNAY/u3/rM8zdBnx+qx8
	 ENbyw3b2xSFs8fvePrjQk+c1PJH5yEQxm2QfdNKeLKNK7mqQmg9GlwI+/PR68GBYiJP5d
	 /thj/JF+BQl3b/yfnq/+30S7zg1mQeZkI2tI/AfVnAknsuAAJ+sWBR/VXhtoOR7qjMq8X
	 jLx128jPinL9uYd6j9fEVM4D1IxGJb4M9IS4tOnRsx9mY2K1SqbAulKDAkhvK8xybqbot
	 WXe5qsN07bCDeohlthv+gSmmlix47c6GadiY/h64P9sv84t5UuS4LXkrnaaonddUSpw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="bhwv/QV0";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.52
Received: from mail-lf1-f52.google.com (mail-lf1-f52.google.com [209.85.167.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68F36606A32F
	for <linux-usb@vger.kernel.org>; Sat, 19 Dec 2026 13:49:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68F36606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=bhwv/QV0
Received: by mail-lf1-f52.google.com with SMTP id 2adb3069b0e04-5c568b2e475so4199e87.1
        for <linux-usb@vger.kernel.org>; Sat, 19 Dec 2026 05:49:31 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797688169; cv=none;
        d=google.com; s=arc-20260327;
        b=cASi2M9pK5gKqVv9rbTopFaqA7fEIRJvq0gCBlrv0qEGWDPVyyIvfyt8yb5Y83ME1K
         ihSZJ9kua+f1viyR8it9MyY5yGMePf1/xSWqbd9u92Qwu9ZhT3xOegK8o7PEsGipVaOz
         02m8k/9+RUZD0Q7jM7j4j60QAVDmI0v61wmBn2FWaZtWFcWRj1p1VVpzAtHMw+c8JaQO
         EhF1LTqBrfreMhkTwOlwLZYXwFdNZjp/1FkjAK1+Hi+A2XE2qflP2klfdIx7lxOQxlaf
         nv6sg0WILgN62hqwxeNc5Xg7S4OqdO4iHjXDMVG0RY84Y66LdObD251whfeg3XJr9LT7
         PEkA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=MZIBxaAR5ynvxmqJNGM7VZZ8+Nx/yoFSzMoRXINNwMc=;
        fh=SkXzQBlSIis1y8BOuq704XETBUleN7nN6AE4P84ZbP8=;
        b=It2g5LcSdI22fwG+1HJwbP3Kukqdabmg8N++3elnGLbdjdgTW9Npad3TgKZNX4POoN
         M5Vfht2TiFpSqpmKuOB7/13U6eJOinwsaFUzqNAlu2zAweYbscXdjNAY6IPmk52AmYi/
         6hkdtN5fiNJoCgzIdK+xfZqKYkm7ayzBaWxa+TnpGcWvE0vPR/69y2itAVMVgJlsbTD/
         HejPBGOrZVPWrBTn1WFdRKJj2VhG4bbXXMQwPiLUQXDAbcxx9vSdTgUmmpN84Sdpz3o0
         Vy9Fdn+ohs10y5TZKMX3ZwMUXoJVzxJ7zh7sK5uSDO7RVZMTjO9hgheTFclV8qp4tppJ
         WNZQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797688169; x=1798292969; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MZIBxaAR5ynvxmqJNGM7VZZ8+Nx/yoFSzMoRXINNwMc=;
        b=bhwv/QV0t5PlfhM3zZx0Dqi2taQzVlwm1Vwt7dAlETAqHaUW3lXnnstDgJ1UIcnOGM
         Ilp4lEMRoztZ0Aq6wCzeD5NQHYMgXpD+AwvtQ1dbKF+q9EsX3DltGl8pf9tc6OlnUkSL
         xO62LozV7ufVKkVHfhp5XmUx7nC8+xpO3kwSgAXr2b089F/Q+pqPNZw7C5MqjrJWeoRN
         ceb3Zmry2Koj2p6zEfTT/p3NbLhIqVCGWQTIeVmb7rILzk0MVwKhT1e+Rb+obAOVXabQ
         QETQQCm4HnpyQJj3VaAJ8tWI7Bag0ItlKhHJ4Zr2bdzdAb0+pRDmpQyUr66HazHTZ4Gt
         PYww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797688169; x=1798292969;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=MZIBxaAR5ynvxmqJNGM7VZZ8+Nx/yoFSzMoRXINNwMc=;
        b=xMVyMnKylU/SoTulJ5tZEtkQBC5bf5TwNlcR7WzKF8M1JUcYvlkQWEkvqraTrmJ6D2
         5XDNNiGAnO5RrdHbVVleTLLuaosJ1UODYCIdQgofSufAYsEg/43dgORuhqgyV+987CI2
         AtWsXo9mofh3RwrRh3IDu1t+hlEqs4rYefTR394uSsXsidrK93gFojLXIf00NSkuYrjW
         uxsQiWg/4UNLtn7KPb6y4rGoPcS4YXJiZ2qrgzZmyvW+ROqV+8euqpzAFfiXjkkIkQ6s
         5gvOIX8amR5DMC+xXokjvARoIsAZIyWuUUfyZMPVsZxsRBjoojqcAd7EO5rQeLEa0e2i
         0igQ==
X-Forwarded-Encrypted: i=1; AL+hErG9Jlmi+/lvxreE84azeunZjmNw34q6Ltg84o/3HozQ+2l6UUKb1dtyNpCAo65bNsNsFxkqFXUgC7I=@vger.kernel.org
X-Gm-Message-State: AB4q+uEd4sLo7anpz1MQBZpQAb8yVl5dISLWL5KmZDTXYSGEwXqPYf/t
	Y5lMAJoN7AbqGy3r8ny02dl6MK+Vpf/s+FuEPzrlcmTKhlWGiqZQfidoXUzh+GwZNnZWfnMRg5u
	mF2t8qff4ThYrsUSF/6kJWls78ciRDisSX9bbHYeis0iPKlrEc56NZ1tC
X-Gm-Gg: AZFdTZd2OagF+GeaEMpS4xDYUt5UbTSx7W8E2P9wOF2YNX6t7Z7qpx7bjcdcMSd9Wzi
	JeWTeP0LzmJ9SL/x/ubpsND0+pwSdGQCWCPhSngsGKCgdO2neVzOLPHCAx7dpW1kGW9meaWdfVx
	abD1LURvIITaosYXLO3KDZl9GkZinnP6zgbPwr0SVMG77Ju7cxVUGZ/j4OcNyckioPo2ZK7LwAB
	7o7oeocD8MtOdkYmR3lic3zbDqC2KiZwEF+nVFT6V2fEMPVN9DmbBFNHVuDlq/y1H7amQFSU9/0
	AjbSIHudGG+7l2tn7eRqMoxNKFNxgfVNjyHIbUa/a7DprCuq/VKTT/j1WUEOEKw45Cb4jkZoZW1
	ydmwtMAgmsSiO7xs1VHShdAPHZT8s9grZ0KvU2QXqX/UeKUSNUkA6Cx02IuM=
X-Received: by 2002:a05:6512:61a6:b0:5c1:4f9f:1ae6 with SMTP id
 2adb3069b0e04-5c57e565944mr31890e87.15.1797688168901; Sat, 19 Dec 2026
 05:49:28 -0800 (PST)
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261219094902.2250467-1-gabin278@gmail.com>
In-Reply-To: <20261219094902.2250467-1-gabin278@gmail.com>
From: Kyle Tso <kyletso@google.com>
Date: Sat, 19 Dec 2026 21:49:11 +0800
X-Gm-Features: Aa3M54qETaZu7E1uv0-J8z-oTEF-F3h20nuFLLNsD7GKs-unlU-bWSoCk04RR1Y
Message-ID: <CAGZ6i=1P6Xm8ZbzLYeq50Tzv-FzCUeayw8mpXJGUZzh2t_naXQ@mail.gmail.com>
Subject: Re: [PATCH] usb: typec: tcpm: Wait for SinkTxOk instead of polling
 for it
To: Andrey Derkach <gabin278@gmail.com>
Cc: Badhri Jagan Sridharan <badhri@google.com>, Heikki Krogerus <heikki.krogerus@linux.intel.com>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Guenter Roeck <linux@roeck-us.net>, 
	linux-usb@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Sat, Dec 19, 2026 at 11:49:02AM +0200, Andrey Derkach wrote:
> A Sink that finds Rp at SinkTxNG cannot start Discover Identity, and the
> discovery work is re-armed to try again 100 ms later. Nothing ends this
> if the Source keeps Rp at SinkTxNG for the whole contract. One USB-C hub
> that offers only 5 V does, and the port then logs "Sink TX No Go" and
> gives up again ten times a second until it is detached.
>
> Remember instead that Discover Identity waits for SinkTxOk, and arm the
> discovery work when the CC change to SinkTxOk is reported in SNK_READY.
> Arming or cancelling the work clears the wait, so detach, hard reset and
> a return to SNK_READY work as before.
>
> Fixes: c34e85fa69b9 ("usb: typec: tcpm: Send DISCOVER_IDENTITY from dedicated work")
> Signed-off-by: Andrey Derkach <gabin278@gmail.com>

Acked-by: Kyle Tso <kyletso@google.com>

thanks,
Kyle

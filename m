Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797515064;
	b=zQ7s2beH2W1+Y3a4I95HpBffJwaexoUmoN96mOpY/KWe8FjSgrxTfAZwXW0c6dZOq5Bh
	 2WW1IExcKasxh/fecYqibRfGmRfwuWZNlMNyckdi5r5T9fKqjtKhdXN0aEnFk34CkWgXn
	 zdGHs2Fv18NG4wlIxWI/5OZE3DuXKTosCocgfQYl0bVyWYBxXBcS+Ms/eLEdiNjER4wgf
	 QPUykSP8Tx+VicId4lSH2lFBC7955AVull1/EIW3RqEC60mhZEV/RGBC8IwQaub2h0GSS
	 p65Yjb25pjMEQ7dxYeMhjijVi5dPl2/RcFr7DQ2EQCpt6BI8dY5k1x5oMUCysUj9zNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797515064;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=IvBykxTayGbBHAy8+PWaxfV3UhF00dZSqKfwS1aKWws=;
	b=0GXNNwkbXTttdJ0SAdKFXpLmvvRDHF3gTLoY9lk1A003V+JZtiSYo+z/Har//aQawnTm
	 2Z04BzpTqCXIAtFTcfGKxJtPjSYVqY7u3SdNPp8IkHmz8ZVNDC8PGz6no58+tMpsStyma
	 5BDe57Odh/znEQ6REqJmmhiznVkp9b/1+fCgEbrYE3vUXmOaLuSOD16FaaHKTNsuiU5IY
	 8EFqSz9huPk17G1n5faWWdd+0hf+v3vr6ihuvD+QFCPrHGDTUXM9+IJjOrQ9r0oQhECzF
	 PjcMe+g6OYWQdMQMuXlAzXzaklTVe23WKRZh/f7wLS0Hskch/UR9/lXzIp/uWFtxXYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cLovDWZa;
	arc=none smtp.remote-ip=209.85.210.174
Received: from mail-pf1-f174.google.com (mail-pf1-f174.google.com [209.85.210.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9997606A323
	for <linux-usb@vger.kernel.org>; Thu, 17 Dec 2026 13:44:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9997606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cLovDWZa
Received: by mail-pf1-f174.google.com with SMTP id d2e1a72fcca58-8e0efd1bd5aso316620b3a.3
        for <linux-usb@vger.kernel.org>; Thu, 17 Dec 2026 05:44:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797515063; x=1798119863; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IvBykxTayGbBHAy8+PWaxfV3UhF00dZSqKfwS1aKWws=;
        b=cLovDWZaAeoQIXAOTSleoKOik3orc0ip8h3cIBvFTCRoH7jnRJzrmPj4cvZj/mk97O
         gjVMZmfVfbCNWDcDm4hieuUTzdTdvoLpNngvUgkfgXQVTVqir1UuTBmEs/eHZXcf7/hd
         Ebzc1P/FnUKxyP2wuQ+bF8VTnjvngYavrgRZSpHO/onWG8Qm0zur95swNusPRht8esbQ
         UnJVHn7R46O2EVXtgfsOubUQRT8c2x6A3jr9OCtJx6GNe0PGLfnVyGQBXolFDsHEophR
         OenXHDDX1RvpCfwzfZQ26aXKoNa4XC7QEwbvkDdvHBf14AvazhSNGaGxvepw84CtShkj
         mBng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797515063; x=1798119863;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IvBykxTayGbBHAy8+PWaxfV3UhF00dZSqKfwS1aKWws=;
        b=EKsGcsGI7oxygQgELx05ghFA/7fyvYuofposS72n8wyuuTfwf6BxM+he9z668NaKzd
         Vfe0iW3SS7Z5LZc6RQH5Gn39q0J1URorxMQzu/Oe0puzbnwntchUmkGX5mdJCfUbq+GF
         +Nujld5RKcntyv5+Col6V9rmZQTXLkGu9mjAOy5YhcCNxbC/b+sT6V8hKY7Ew48vtaBC
         /AgnWUA8aN4BUIhVY18X+qVaWGCzn5+G7gvAjGg9kEB8OFAH1WkMqPCMIRgA/v8C8mnA
         ejheUDUHYsLE7CaHDhwqIN9QDH92iWn8zsIpmPly7/N/JjgofpTz8y/bCUoFZWX1CzYp
         wHIw==
X-Forwarded-Encrypted: i=1; AL+hErHC1Bai1c2K7s7yNmqpzvX2vvv9ST7wuAJQ7JF2eMPRPKQapcTG5C8y7qiV5f/ouHJQKFQQ6OsmEcU=@vger.kernel.org
X-Gm-Message-State: AB4q+uETT3PD8m2Hv/dovxRGhtS65VkY0jJ3axNW1GF+la2HdFmZ3VES
	n8tLut0CgfqOi/5aUEPvUg5NpaLgu7wry849RIAdV7Rw0fWnBDL5XJJE
X-Gm-Gg: AZFdTZduIWXFHyFh+eel13Rh69HZdIeFCnEJViip0HZ0HfCMs9i0wX6jjfm6mhXbYjD
	PgPX/KTLIzGc1fLdDEGFsQbE1CZ5krKW3q1Lq6EUuA7sLaB3tHcgUxUMGG3aHSodBvDdE7R1qSo
	PJuUgbV2ebpLtB/YQI+uuddHumR7LxPwxVZ0LweL/SMeTaN5261S+VUoxRSl9xiAS4Mdc0hne4P
	6h8h6o+jY+QPqNgLkbw0oPvsTUmwGgU9sgvUd47qLMeDA5hIOqFKuEGW3v+T90if1z4PvgzcJ+v
	658uNKfCy7DmNXBJ0/Le6rD/sChIhUA2dtCZuAo9Wm2nExaw+ULn/J7HhtdDTsYb6rmeAln5Bjn
	KnodTICIPO22byYRX1eEEO8WxDES1SQxL4ryyVRmFrVdf/3cGEc4OAasFrf8JxZnCgvg17qdTGt
	O0RE0XHmvNd6znO56QjiBiTYsilBRt9iLPoSafimV2TjGAcmRHVdzxqAbM1Ta3WoGENbcnMtA/0
	FXxVpn39CcMJceojh4BArG0wuFsa3foK9oIE9UeX9nwBbcvcs7WaYyfLaWJroUIsEfaSjPw5Oxk
	qbMtdJAI4t7nmhGMDqBevDt+YToMKE6OwrmcZ2+sDft/A1MobgP6iNDnG0S61A==
X-Received: by 2002:a17:90a:e7cd:b0:3ac:a11a:7c7f with SMTP id 98e67ed59e1d1-3b96fe6d5d6mr1307694a91.23.1797515062928;
        Thu, 17 Dec 2026 05:44:22 -0800 (PST)
Received: from vineet-kernel.. ([106.51.245.14])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b956d1e8afsm8749619a91.12.2026.12.17.05.44.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 05:44:22 -0800 (PST)
From: Vineet Thakran <vineet789thakran@gmail.com>
To: Greg KH <gregkh@linuxfoundation.org>
Cc: Hans de Goede <hansg@kernel.org>,
	Sakari Ailus <sakari.ailus@linux.intel.com>,
	Antti Laakso <antti.laakso@linux.intel.com>,
	linux-usb@vger.kernel.org,
	stable@vger.kernel.org,
	Vineet Thakran <vineet789thakran@gmail.com>
Subject: Re: [PATCH v2 2/2] usb: misc: usbio: check the control reply length against the received data
Date: Thu, 17 Dec 2026 13:44:02 +0000
Message-ID: <20261217134402.120850-1-vineet789thakran@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <2026121458-preorder-mockup-3e45@gregkh>
References: <20261213121629.415179-1-vineet789thakran@gmail.com> <20261213121629.415179-3-vineet789thakran@gmail.com> <2026121458-preorder-mockup-3e45@gregkh>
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

On Mon, Dec 14, 2026 at 02:42:10PM +0100, Greg KH wrote:
> Are you sure this is correct?  Many people keep trying to "fix" this
> function, and yet it keeps breaking real devices.  Please run it on a
> real device and prove that things still work properly before touching
> this driver anymore.

No, I can't be sure. I only tested it in QEMU with an emulated device,
and I don't have access to real hardware, so I can't show that it is
safe for real devices.

Please drop both patches of this series.

Thanks,
Vineet

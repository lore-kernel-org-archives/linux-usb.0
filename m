Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796896107;
	b=sPx2opyaqoLTrv0MJHZJJb4mWk4ZKPpPvN9L6M4ebRn5BL+Y51/5Sl2Ap70/Bdd4grAf
	 9kQZsaof4yEwYdkfBApjJvZ6C44ATD53y7CszITGv5d00uJAFSKiIvNDKJiwHQyL8vNb4
	 L8bzQGC2jjJD4zUkt8nP8xoQNnmEsqtX8AsVIcQKkfaju6w9gmg4uynbReAy5a1XGdFRg
	 hD6YnFoDMjcrlaOIVYAsT7pULyMO8vRE91elJs3yc3tIKnsF7kHuu7aC4IDJy7hBJrhBC
	 LRTW07EHNQcZLONRYINJ0HtTH/BKl53Gvvkgw6qidH4zqkHhEhluYCnA6yhLz6U7OEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796896107;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Content-Language:To:Cc:From:
	 Subject:Content-Type:Content-Transfer-Encoding;
	bh=26UE0dT/eFmnqki0pY+ChrwffQP/VWuDt9hZP4GbMSs=;
	b=TpUmz4cbKGBTvCMlEKc2KTnYp8HHhlX2huRWsPEBoclwkIuRdqDL/O/bMl6EQcv/tRpr
	 mrIfG3d4HeHPf0D8sNfISoxXigebmYjiR8OIOEkRqhQ1oTCMTilfaxG9ponA+ZkQGg9FV
	 sGZZo50XlHLTHTigKuA0Uwgx5dUPzu76Gn9e+9tuRPTtFSx/x0iXe9z8enFGZ9le8tNcp
	 h0HRnbMrvW6UKDYC7BMg9TkBfsXqgbV4JdSRJ8zkc36TxRbffTrqLUaUMXpqNX9gW9Bko
	 LjzuMrxu11EYDjtq06OGNEB2wboO0pzKoDJL1eKZ5d2e3STAbldWP5AQGeDu2zRBZZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=Sb8aWZCy;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9ED1E606A31A
	for <linux-usb@vger.kernel.org>; Thu, 10 Dec 2026 09:48:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9ED1E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=Sb8aWZCy
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-491846221ffso1795618f8f.3
        for <linux-usb@vger.kernel.org>; Thu, 10 Dec 2026 01:48:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796896105; x=1797500905; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:subject:from:cc:to
         :content-language:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=26UE0dT/eFmnqki0pY+ChrwffQP/VWuDt9hZP4GbMSs=;
        b=Sb8aWZCybpYI0z/CwtfSU292PQ0PlhUZVWahjBrkqvGSzWSY9yvtqgnnyXQ859x2il
         3WQNscY5HR60q2k9MXVkML+jtcN21kFiNRgpa9xtGxtC0Jbi+QAMuJnCxofoOc/1ndTT
         c3Eixy93njJJv+McfsnR40a2vySJc3DYusG0FxKvspkrt/kQwXIeqxX/7qxmk6R8MpK1
         8mmJlJpBfLrJh92uKKMp9dRnIDEcHMV7rzGuKaItEx4+KQ0NCXEAsTATn3jgi2cA1TWP
         LJy4KJ39/o5bqpHriQSGWo7nSjmMnlxVntnHwvU874RIz1ie9l8rDfo4T1f+vqgKbrRp
         MXVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796896105; x=1797500905;
        h=content-transfer-encoding:content-type:subject:from:cc:to
         :content-language:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=26UE0dT/eFmnqki0pY+ChrwffQP/VWuDt9hZP4GbMSs=;
        b=ZisG/lgr4SxvdJHmGgwcU3wbDTFk7OxINjGxxztEFmLNMi3jI31qHyf7S3RN45T5e6
         Z25isPWVQSAGAdjJacvoGJwm7xeNvHCA/pfgmudrzmsumERwbw0Ib9AtQEn2U+DYDiaj
         ohcJIaxeu5E9LM7ofm95araS0ijpfe6cmb6IqdaqdwXl+TfnZLFVcV9gtU9rw5XmFzW5
         OPFSFRX0x9B+Im5nLs/PdRoksw686Pbr3PHIbG2eLiy3pY7ey/WUQkZu3/sYCWYxrkHe
         f/ePP7ggmAHuoVF1xYxFHaOO+XYdakgghFFdAzzw00sFuhpOoiC2ycLad+Y+qd/LmCA4
         vNxw==
X-Forwarded-Encrypted: i=1; AL+hErGGqyuVbxfr+cwbXfW/S01A2wA+ShMzzOivTCplhljk6PkdJbad6+K72Ls5Ju4kO0ZglRx1GX7bDDc=@vger.kernel.org
X-Gm-Message-State: AB4q+uGZMVrHilYTz6S7RhvO6A+9Ey0AQOu0/+41x+qhW+drBRB0yp+i
	24Wcv1RMqRVMEIY7L/H+W/aRKEqNPUzDNsJArn+xKLvv0rrybEyzMWNF2OoK3uN7dmzQBRr6Lo6
	KEGOt
X-Gm-Gg: AZFdTZeTkNc4esY2kFGHVo9r8CEvYucjj8d9l1fAeTTWrCA8M89FA2UoxTpHy9NdoZo
	iEihBZFfQOTlDmbquX6FJU8Hoi579Bh4P9UZ0TomHLdtBC9jn/QDGsP/CBkXbQI0Fv4wUiEszA4
	sbJTXuhYWu42Vkw1xwRykdE1nY6OUXY9T87NL2aoY2Y5K0dTFTS5WqFS6Fqk3pSvsijYPDMY13E
	v5K9rH2PP6gFJlogVkNtxz9LMvdJgZwDGRzlvq6RVvAM72s8jTsb/PVfn7LPhN1ghIaf6UEeY8K
	8wjoLU/2REdAHKhKkAFFOEwDHuHApRXMKt7vxyF5ZUswWb0zsmcZeIgswTA3JWr5PGMFfINA/vd
	pgd7R3HEiJPaSQcCoVxfM4XqacgEFanIA4yGnVaJqrhB7sZJTjTknpHSgdTX4cGIWKv2orQXN1A
	yEWTVvQOfKzvu3sS8mB3a2VoijlM5vPAWlMi9xaZyfJLgKIsXoLr9zO6HMTOnWWa8WboAQycTSe
	0/72fw156xmGWOhw2z7MrU9MvIU0RmvwBNVVX3FonoF4AL07vl8dhf2OQq4oHMcjtXzatOCmZwo
	DX67ficdJI6c91OCe6Jy2wgQT+Ku/3Sky1+IN5/Hq1ICJV5inesiuCf0AMBkVKz8tHAunw==
X-Received: by 2002:a05:6000:2999:10b0:4b7:8363:682 with SMTP id ffacd0b85a97d-4e04adeb2a8mr7100003f8f.16.1796896104996;
        Thu, 10 Dec 2026 01:48:24 -0800 (PST)
Received: from ?IPV6:2001:a61:139f:7d01:401d:742:6d71:beab? ([2001:a61:139f:7d01:401d:742:6d71:beab])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e0286718easm12115731f8f.29.2026.12.10.01.48.24
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 01:48:24 -0800 (PST)
Message-ID: <adc4a3f4-c96d-41c9-8261-738d3c7e6701@suse.com>
Date: Thu, 10 Dec 2026 10:48:24 +0100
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
Content-Language: en-US
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Luca Cecchi <luca.cecchi.info@gmail.com>,
 USB list <linux-usb@vger.kernel.org>
From: Oliver Neukum <oneukum@suse.com>
Subject: lost patch series for US_FL_QDEPTH_075 quirk
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Greg,

could you pick the patch series referenced here:

https://lore.kernel.org/linux-usb/20261009081225.304319-1-luca.cecchi.info@gmail.com/

respectively indicate what is missing? The quirk it introduces
is quite important because we do not want to disable UAS
for devices that only need the queue reduced.

	Regards
		Oliver


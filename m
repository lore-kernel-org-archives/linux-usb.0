Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796028729;
	b=JXsDIEafwbORm6ADkQtkCcS/UJPyieKDv0kTaWeaIwSif7cvDtOo67qwQwvfdrH/Mk1Y
	 n0yiCn8ERhC5LYziwkLzvGvmTYhfLvDb67NcmWp6BbJPm7/n+UAbIfI5YAAQuQfybotZ3
	 10uBTSL5HwF8XTMfEoBKF+IC32rLyvl0wl8xW7X7idih5SELKcubOErOeTJOF8DW5GBbh
	 cCtGz+Nz9U6MVVL+PjM5jzhXob+99KfHRVfF+HlmexfeDHqNkH3dc9+z8uKRcnslrrpF7
	 l52V26LExkG1wiMYVxVWuzTwuXUtBoP47J+PWW0W9ie7DBMXBCg5lbl44BGCOoFxYSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796028729;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=L2MXZRGSXMcxPplx57iuzh2XgbKwMLoVpRSaWcT/AbQ=;
	b=chmez4A4GMboRkXp9xb1zp9T7KuCucYZQ3aarFdGJ3c3DYeG06jcvInVRG1sz+u3h1Xc
	 eAeN9pFyQ6Tx35uDc4lbzhHappksboFfazxHOsHMxKdA7ppVYy+3USnxAGs1jdqUgbeMm
	 ehB2z1M9wHOVj/7YJbNRH9qg5gykJTcWyZ4q49vsf13DCm8Gf374OlV7jOKdoFLkx6piZ
	 ZDHdzSznvCsFOieUhz6hEe9bInFS48dSYI/Qd0P57w0vFAQQlXIMkgp64VIqvXNXR0yKt
	 CtFloXHkkJ89uqQN1GHdQ5ikB4kocwMXIimFhzwhZme5Z4/Rc5P2jlKyi9UQeQdVAgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OGmRTYQI;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBF0F606A327
	for <linux-usb@vger.kernel.org>; Mon, 30 Nov 2026 08:52:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CBF0F606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OGmRTYQI
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-38692f62b22so15084032eec.0
        for <linux-usb@vger.kernel.org>; Mon, 30 Nov 2026 00:52:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796028728; x=1796633528; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=L2MXZRGSXMcxPplx57iuzh2XgbKwMLoVpRSaWcT/AbQ=;
        b=OGmRTYQIVF4UQERuSpH/nBnkpBXnWvRyIYcGN1ZJ3LMFASQs0z1CIoMt094D7/5LGL
         uACZIiLC4dekfm9eImIbFGnK1k/qKtPM9514885po5WZLeY61ZWhdW8NK+kkUGRcw3zJ
         oxsN0mw1tHNDAJCwKDaFwaEOQqCYspPy49V1DuAZtiRuwstLUNZxU4yxAUYdc/6tO8Sy
         VHwMrNBgg0hcPGdYdU5B99P0r7iXPsFkTRJK6aYftzjdBN1GSpejwehHuK+v5n3Qqr6V
         1wp1XgNazNZ2Uh95z56EiDN2UW/bC8B+xB7WA3bw93fgOrJRq7vUo6l0y7xQllwgTsUl
         FkyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796028728; x=1796633528;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=L2MXZRGSXMcxPplx57iuzh2XgbKwMLoVpRSaWcT/AbQ=;
        b=RP4ziSlBHJSeP6R7jfXA8zyzvpGec0SlXzyGfJpZiGN5XghSM/uLfkV4n72xNIyqLY
         JFdWhUQC//BINQfvDyPk8LfmBPYNAXC1EbxgM8SlJQOoC6Qkw5nMgPVzJmzvo3jubI1k
         CzpI3A+6v9sOLkuVExosEvtN4N32NKx4Ti1Yep5SPGod7zCpjnnaUp9lx9Xffa95GXqG
         mzApMDavph+Z9672PnOhEjngEDAh8M26Ww6/TdzsTgn1vCQhjbFCkbrI0SI5COVcIN7F
         eJC2za9GYD6680x8SxHs8FyV+iDlnJi4vhY4n4jKgnmCYp+r6URp0FPy5QDhdHoO7dPB
         Kg+g==
X-Forwarded-Encrypted: i=1; AL+hErHYHwvAQYa6bAAd/hvYglxSvT7jWve3WrkcJagSc9qgd5qqLZU9k0jGjrJ6o5OGbjVY9X3F7kDKE04=@vger.kernel.org
X-Gm-Message-State: APuU4Z9EXe191toxzogDUqs8c3+4Z2daKZfPmLSFuQDmXbXshKwg1UFM
	B11XJ3fHeJ3wMHfzsjx/mXmpc3TR5vxydFxgZXLSjHdJ1Pn+wV5eN9SLQ7HchRE=
X-Gm-Gg: AZFdTZcIEreRivA48Bqtjhrdw+rqqmi+oPURWzFZGVzyJZI7nrM5b1j7UMvZNilFHIq
	W0QprComrhEqenu410RBxoI4MfBuovv7QFdbGc6TP0nDNU/iHwyi+44V/jL/tJNDbx/EcRAoLS+
	EmqY7DE7RAOhePFBTfForI98ztGf1cJdbAHDUiD3RYRJOPdb9hG+XHtxPpro3ZrUGT4GikTMG/j
	yqgPDUmJXT5XyvTjv8RwRJS17wFH2nbDP+YXi74jbAcOgOZ9GCTbdeG4CdGSkarOnq1polPE/Qw
	x3rOLMJRmhhhanmXE+yofkGUFQSbSeWUeIjtinb9JbZhVIpx66AO4SiYFASYt94Xn2TCcD2f2YX
	bbBTb6R6QAn9gMTtF4mTky912lRUPrtfsH3CUf+PYszNGZ7B+ywjBQmU/gfX0BPF4AakYjMfHyy
	vbH5iWJFf9/OboAzuf2mereJmqGAAOUmRUE0552TtT0E1j/d5XXyNLJRMeW9IR+YQ0E/a6Jqd0y
	WhveLZm/6tVgml7GhjrMPkOBVdRhAhgEtD8YmDJI1+cLSV03YmHsr2iuDUdrZMOGEclrMvuW7L2
	FUfI31VvJTGO7L51mHv3Q7H8VIg+UUB0egG/HvNtv9gXshdGU1q8LAGJecy97zH7Kv/2I6zy1x+
	dzVS6OCzFKQ==
X-Received: by 2002:a05:7300:f0c2:b0:386:688:7f25 with SMTP id 5a478bee46e88-386068880f5mr34131529eec.18.1796028727958;
        Mon, 30 Nov 2026 00:52:07 -0800 (PST)
Received: from at-Standard-PC-Q35-ICH9-2009 ([106.221.64.11])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386f6651e2asm23975556eec.27.2026.11.30.00.52.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 00:52:07 -0800 (PST)
From: Atharva Tiwari <atharvatiwarilinuxdev@gmail.com>
To: atharvatiwarilinuxdev@gmail.com
Cc: gregkh@linuxfoundation.org,
	linux-kernel@vger.kernel.org,
	linux-usb@vger.kernel.org,
	mathias.nyman@intel.com
Subject: Re: [PATCH v4] usb: xhci-pci: Add Power handling for Card readers on Apple systems
Date: Mon, 30 Nov 2026 03:52:01 -0500
Message-ID: <20261130085201.1233-1-atharvatiwarilinuxdev@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261123223138.1165-1-atharvatiwarilinuxdev@gmail.com>
References: <20261123223138.1165-1-atharvatiwarilinuxdev@gmail.com>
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

Hi,

Can I get an update on this, please?

Thanks,
Atharva

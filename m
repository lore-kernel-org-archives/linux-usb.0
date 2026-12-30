Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798613045;
	b=jLLvvfVorbc0kZkAtKey3or4A0jjZoJ6g4EKr3OrY7SzjUWCBVAhXRXp360ZCF+AKyDK
	 KaDnUo/BxGg7q58a1kOxoZWG6BdYZecaQjFQjmiJBOMB+KpWrGxx90Snw6TSP8r+4iqri
	 lYzLTyt9T1VwVdYz3ZXy+LoiQ8SrD4dZMPNFJ+We8nSQDeYB3nqPRxqyWfOiDuuI7h8J8
	 RwN13i3cLywH0tNOWtlq6WwotQui+1TnF5Yz0OkZ7nE+vGk40g5zPe6VpCJIjxf15hJN0
	 ZxzJ8B9dN9jEPqc592MnXJpInrDpGleyMxw2AbU8UyzmX/xnXPYoUdV5aQtyPwAZ59Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798613045;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=hcB9BOin7duvAQUQhH2Xj/kD5HYRZtHEGcs4kBnNmkQ=;
	b=vJ+mx+6GTFtodF14X4LmogdZyMzeHGLU8ABe8yshHtAV8AlQ1KQn0cvQFQJDHkKMwZsZ
	 MrlACpcLSXQNQmrrDvk/yV2h7RcCUIHeakbduIe4t5qJ2WYEzHC/FCvnDiTMq0W69TmLk
	 7+quTLAHA9iOdre3daCyF2TFzuygbw38F/KgLpIL0yRdt5ZveXcCSyUWqRJKFScEtzudH
	 /a7hfpF0aao4y4Ik1Ac6svuQtbgnwdCNYje2qhzksab0uZWpKL9mErbdI1roY5H+RMehV
	 z3R63zf+aHE0/2marlRD44FqdstNiSpEwUDTh4N52HFC6BnqBEK+nXXDM64/HL/YyxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ADQfO7LG;
	arc=none smtp.remote-ip=209.85.210.172
Received: from mail-pf1-f172.google.com (mail-pf1-f172.google.com [209.85.210.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB9C5606A335
	for <linux-usb@vger.kernel.org>; Wed, 30 Dec 2026 06:44:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB9C5606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ADQfO7LG
Received: by mail-pf1-f172.google.com with SMTP id d2e1a72fcca58-8e0bcaeed37so7353686b3a.0
        for <linux-usb@vger.kernel.org>; Tue, 29 Dec 2026 22:44:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798613044; x=1799217844; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hcB9BOin7duvAQUQhH2Xj/kD5HYRZtHEGcs4kBnNmkQ=;
        b=ADQfO7LGMwbRgt6fb4hHhCOHJcd6C+6JRbYVhCA/eozM4FGnvGI7uVCvqp/fWZxOC+
         eaENdvOqPBBedwOzkXpoDCuDjoWXyQ9pRUZCMeaD/CN4MiA8LpFyd7zbbcB8Rxnmn2Gb
         Ax1XZXR4wg3olh6YWXub8a/RO24kPltKLBh/XO46V8PM0vvm5DtFErdQoqsOzGDKZdvd
         CI9oYuHVRg1/o/kl07bWi97bclQlCMtM3rVyMaSv733gtrOFVsaxKhdfFeUu5l/qEsac
         /32BGk/VGBVsgN3ggAbcsGCjDUpTuytP0hLaRp/p8ReB6ezo49wXi9RQwvibrKI8twDE
         OPsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798613044; x=1799217844;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hcB9BOin7duvAQUQhH2Xj/kD5HYRZtHEGcs4kBnNmkQ=;
        b=VTsODNmzPf7AcXk81TsD7SKWBIVKqGuQJ6jGm0DgKh+8TtW8C5+PFJ02CgxRr3jaO0
         eOgreNbpKko8XiioonIi2usFk8wMpiw3mu+e/0FZke4CoKFDagjJPZX1miu3pMEZ8qSk
         13ImednE+zNR5yWY1DzUsROA3sKr9n7RKlaYGS3Cu+2i/1Wodl8BRKRuCFac2vkV5n+o
         U7bWkn0TxUoUVlylP54bPJp0EjpwbhAbHkY5dpXxAawESH40urTzcP4UoM4ioy89LS+G
         hhF88V/A9fSq0K4U5JJERL8gzA1UeiKfJGp9ex0S4xOhDD3ZMvxJqXU0yZ8ic7uuDqZt
         vL9Q==
X-Forwarded-Encrypted: i=1; AL+hErEZ9YydRhlhH5ygzqpIFRKaUckrqsBgx+BvfnWgbaor16spPENMwYnKHZN7g5vI1R/X4IpvvoaCrlA=@vger.kernel.org
X-Gm-Message-State: AB4q+uEqDc9CfCY0daBR2oxjh/c8dohLtkg9zmpvJ7An2I8Yk2qrPSCS
	bBuW9mRvElIiTvrzpTO4Jh7GxaOnCl2Rae15cQQJNK8sVY22L1EBt/oooBWQwAWr+5MmZQ==
X-Gm-Gg: AZFdTZfrsspv8njzEGFCc3+IkTCUPbqZgNk0hwTvmLUaS9dy9rgoTN4bQ3Bsk0gmlO5
	vzVjMxEqMCp7oM5xGEPmcrvSzl0HzpRa3kIFrv/W3g145UNozAjA7oxBSr7OlCzBoLbKpUnYKd9
	toYUip1+nAY2tfIGvVz6tna5/5xG6BzsLWxt/AfIg22ALPPvwkaTCKDLFgPKbjhANjVtNxuc3/x
	sPFUyal0o5y55xv/I6d1m/ezGtepIsV9yruWFSXYvMLhstlm/BnGX+PWWkQvGciqZIVIzUIJhFC
	H07lPONPG0ah2n0QjSZDJkBOCXmtg3zEAMdG6LdOMRffzJghaAVim9OEtDrnjzn69gdCdtjwpz3
	OJYuDuV75nLUUBHxjweZUOJgz3Em0etzYjyiFpXLh5GZPOEYb2YYT/OK6cqS4BrABKmkWK+u3gD
	bJPCWUkUzFAvINFFmSkLHzmaPCv5uBQSiQs5C28MCzkbZ/FfU5pYOnKObfrbi6IBgVueXlQOXzx
	yue6BUIGI8tPrrlznuozxHIp6sicq0YnOxw/gElNTLsvyEFRRWTG4DFlGYTKONt7Wv6YmuhvhCU
	RkeDzCCYB9/Y5RydIf+P6SBqAAkUpOETd64=
X-Received: by 2002:a17:90b:39a4:b0:3bc:8d0a:ff57 with SMTP id 98e67ed59e1d1-3bc8d0b020fmr7035850a91.50.1798613043387;
        Tue, 29 Dec 2026 22:44:03 -0800 (PST)
Received: from dell ([82.117.226.23])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc453f585dsm25749702a91.7.2026.12.29.22.44.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 22:44:03 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: Mathias Nyman <mathias.nyman@intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-usb@vger.kernel.org
Subject: Re: [PATCH] usb: xhci: dbc: remove sysfs groups before stopping DbC
Date: Wed, 30 Dec 2026 14:43:58 +0800
Message-ID: <20261230064358.1395496-1-0xbeac@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <sashiko-outbox-291346@kernel.org>
References: <20261229100907.2935134-1-0xbeac@gmail.com> <sashiko-outbox-291346@kernel.org>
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

On Tue, Dec 29, 2026 at 10:21:50AM +0000, sashiko-bot@kernel.org wrote:
> - [Low] usb: xhci: dbc: unlocked read of dbc->state in
>   dbc_poll_interval_ms_store()

Agreed, while transitions into and out of DS_DISABLED are serialized by
dbc->enable_mutex, xhci_dbc_set_state() updates dbc->state between
enabled states under dbc->lock without enable_mutex.

I will send a v2 that reads dbc->state under dbc->lock in
dbc_poll_interval_ms_store() to avoid the unmarked data race.

Thanks,
Yuansheng

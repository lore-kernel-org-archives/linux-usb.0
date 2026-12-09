Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796782697;
	b=S168nBSTrDxIdIs3SISQNVQwSW3gLul+hXAjGCm4d8UvC3WqzaExMFkvobNwbMyYkBjC
	 K7A8lynbqRYF8Evc/bxlP0VcPuIJx5tV6v9/7xschBGo33HISndQOSEUu3x4PIjpJiuTB
	 mo7NThuaVDcyNv62ij8HlGFqc45mgfWEHieRXWfZY0vsaU3kDLawu+CNFI3he6jbHPRfs
	 T7t9Hy82AydOLlwP6riNtZrHvD7AiY29bcxWTeoRouE2Cb2zuSs9GYEiapJNNFVh6/Z5F
	 y3wfvX3oov28N8sdHH/aW4+x/8ENsty4P6nq8NuXu4+P7UJBgNJuuXirq+w+IgUgYPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796782697;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=effLxjJuiNO2MeNoyQbdUeBlOf7GfnCcpCTmJfTNPsU=;
	b=M5gQjePMunUXxFZtwbDJZv660mTs5OXnhcCswLs9olOhN4zrbH/epZQKZ15NlveBncFq
	 LgXQ4uuKKBAthkscMOCrh86aPk81FKsfdRfHrLxqhbsOgfEMairNNZ8fNBE9t8d0QHGbN
	 gqA7Hd7NTLxak9XxhVQ1UOxsZtmFSH1biUHdd5RfMdWfJTHVOPtiUXrj4UvPzOT47CvW4
	 w39RHPwamYPQP8azjNDbPM2JEA/I490uunqI6OmXQdmU0H/k6/lNGsSdHrBUQTsMlOESk
	 tc4j2RZTcYqA6ZODWuZHsJEdX9rfbvJBUzOKSkXgHOSN/9aETPPsyZKhlSg4753Dggg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R14Irw0V;
	arc=none smtp.remote-ip=74.125.82.41
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1410C606A320
	for <linux-usb@vger.kernel.org>; Wed,  9 Dec 2026 02:18:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1410C606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R14Irw0V
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-1a3c08d6928so659439c88.0
        for <linux-usb@vger.kernel.org>; Tue, 08 Dec 2026 18:18:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796782696; x=1797387496; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=effLxjJuiNO2MeNoyQbdUeBlOf7GfnCcpCTmJfTNPsU=;
        b=R14Irw0Vwa3a6VA6lNpgo1uzayiGvzxB3NRrz0yi5sABDZ6SeRxr9OYFtVhB/oaX+I
         vxDgwRTXr8X0dh+Rf440e+0Vziq2Aj0MIiIOIq4TVNZJNIVl/2sFrwBZkz1NAVOx5bO4
         EoNAGwP6+JBUXP0lmCNV2Qr6R8DUzKmh+ehLUFitGolQVE4BXHpuirSIo+i6zR7Q2d7A
         PHw/wy0v6qvyzA3+nB6pd0/9Kd8YGEjFGu/PxsAiFWW8uIvoKAonLbC0wcvkvxLDkI3W
         1dqZJruHIqJOyKZSj7U0magtVIspyDCztCBHPD8FGA+0LXg3I8dp8p0yOxsL9eCL9PA3
         JarA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796782696; x=1797387496;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=effLxjJuiNO2MeNoyQbdUeBlOf7GfnCcpCTmJfTNPsU=;
        b=H9NxWdOqAu+jowsP1xtYfFA5cHGlU4EFs5fx0A9kezSte6TcXY+JevSc2ve4ZW7ad8
         BIMfDak+b6QkxWB2S/eTcS2wCwZr8iZfGeFFnzlzP+dbKKKg3gJO8JLNLtlGjxSr/Y4P
         QoMVWJogzx7Gr2/1ZX37dBWkQQ4dQ1GPlhvm+YkX3ZFCPbiCp1LQrA3JkAzW+CWI94wK
         EuLslE4UCgr+O3x9SqxPm10KvC40Z2+SXJzIZhv/rrX1ABlJ89FlRNyjey+L2C7CC+KV
         gfAdANSF35qQscfSzITQWEiM9HIqVu9J7Ybk4gBZDoymCKvEeM6eZS0Fmov3eFIYskH/
         78/Q==
X-Gm-Message-State: AB4q+uHjhHYcoVeeVQQ8imDv4lBHqMlyZjYa4D1aGKfDyeDRF81XGJar
	lxPo/3SWG4XcVtDDeax/93A/R9Rvc4c9dwC10P307qoYaFiCviEhZr9AAsDE8hUV
X-Gm-Gg: AZFdTZflDPT7anw+o+V3RNUpeMCNyr7AbVK9S7dlAIitL1pJA+MtG9M6sNquBQlmPZH
	PFShTTH9GK8v/4aZbksSM4lGhgXU8Mzq3ZzaN2tWbujBUJrf2bnheUf6fbOd52QUZQvvElA+tmf
	LxD7o+50XwR7DIu5tntJR/GaQkNjyCCbdDxG4Ckf8Cf0w3sKhxEsVfVwU+5YlXL48I7Uz+Mjxtc
	Jx5A3JkSxbcuJa+6m4twaCAOcrcJGaPU3uFGk9K3OYCUwBQNpy5oW2LeJ2iVfQ2IkcfFZZKX3T2
	nEvV9TPv+zLkyHDmAMwklCwp444iDOBVA/o5k+cAQ83PrFm/KPX3InQw+nFXo/C537uGCjG7EjC
	TLd0Dou1h7BsuXj/q6UM5sii+3kKg9bHlxug1O8EwIBXMXRNIBNhMJGFcg6oSXAzqfYZbnb9Yiq
	F5OaxCZvg4ghfBdDRnIuN0BUmnb1G0kTSBi7iyvkP5zYRp+Efeu9hqdReySiU7lZ2bvE79aQ1Pz
	7fhkN3wCyP4kNbgkNtxBZn74l7HsVTA8hJx/QOvnUfJvfnptQq8EFsFShixjw77l0e8NawYWr3K
	1Nw3BvsWLTb8Hdm4fQ/VYO4xn9Tc9oT0UhdPLpyNXEid
X-Received: by 2002:a05:7300:d0a3:b0:376:203e:7d7b with SMTP id 5a478bee46e88-389bc4229d6mr1155200eec.2.1796782695948;
        Tue, 08 Dec 2026 18:18:15 -0800 (PST)
Received: from unix.. ([181.229.23.179])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389befa229dsm2616650eec.17.2026.12.08.18.18.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 18:18:15 -0800 (PST)
From: =?UTF-8?q?Iv=C3=A1n=20Ezequiel=20Rodriguez?= <ivanrwcm25@gmail.com>
To: linux-usb@vger.kernel.org
Cc: Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Fan Wu <fanwu01@zju.edu.cn>,
	Huang Wei <huangwei@kylinos.cn>,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v4 1/1] usb: typec: ucsi: acpi: fix use-after-free on remove
Date: Tue,  8 Dec 2026 23:18:12 -0300
Message-ID: <20261209021812.1453332-1-ivanrwcm25@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261209014542.1358377-2-ivanrwcm25@gmail.com>
References: <20261209014542.1358377-1-ivanrwcm25@gmail.com> <20261209014542.1358377-2-ivanrwcm25@gmail.com>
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

Fixes: should be

Fixes: 8243edf44152 ("usb: typec: ucsi: Add ACPI driver")

f56de278e8ec kept the same order when moving to the new API.
8243edf44152 introduced it: ucsi_acpi_remove() unregisters the PPM,
which frees the instance, and only then removes the notify handler.

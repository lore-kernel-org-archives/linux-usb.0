Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796772675;
	b=2o07PWNvP+B3eFykS0a1JiBIrBo1ejXpM0qKSvhwkk1q1iR+G24rH2pWMAT4pQIP15Bf
	 i4EIjxiuX3vwvZhLBlo/+l6pKPMTdeFq8eh2x6AivT/S6YeWlGx+AJtvkkPT5w/XmA1z0
	 uz+9gZd3h/aCDtZcMnX4HSqNeW0LaOZXUT1L0otJbfVA7MSvlyTqT2yOhhZElx/3JHTQz
	 kx2CYw15jM0UkqxCiuzK/8oN7dNpK4iB4BDBxnhK7Hw+IA/789KlERWe37DO2NTYE7iIR
	 xglntFSaHOXTuWANZF0YhNNvtQMj9L3OWGTVFuG+I4JNYsAOiSSXQ3ZfEBt6GLRTb4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796772675;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=6UqoEe6imcwrf8YhKuuFwk4+iZqjJRBAbO/RPqbiKFo=;
	b=kNFy9rMpV/aaJu6WLO8b21BBFLQ8DZfj0uejaqraGzcu0ufCL2XKCyMLC2ZQpqgv6lUK
	 +v03x6puEffT2ox8hm/OyuetrJp05jSuBsLpgU1rCr6nJcbVXSodWOX6LoxoAqzI3oRlg
	 u7GGWyzBvE+iXqdhnTdXulVeixwmZOe6y6Ggw8DiJdDhZUeq6Pb5FJL2izKx+ODG7eQqL
	 mGp5qyb1/W68Ylf8DiojxV9uGVLeph4r2VLZkY6CXr6EEJUXMhCcxMxP/gkUmbpOC4qdq
	 fmk0IgAr1A7/gC+h5JOMvfmKOtrrjLsQuaf/aaGBZ/jxUn2ViUFR3kzfvZryJ0OKXsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zHx1QUGc;
	arc=none smtp.remote-ip=74.125.82.45
Received: from mail-dl1-f45.google.com (mail-dl1-f45.google.com [74.125.82.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5E10606A32F
	for <linux-usb@vger.kernel.org>; Tue,  8 Dec 2026 23:31:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5E10606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zHx1QUGc
Received: by mail-dl1-f45.google.com with SMTP id a92af1059eb24-1b5d5fdefe2so310945c88.1
        for <linux-usb@vger.kernel.org>; Tue, 08 Dec 2026 15:31:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796772674; x=1797377474; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6UqoEe6imcwrf8YhKuuFwk4+iZqjJRBAbO/RPqbiKFo=;
        b=zHx1QUGcqrhjE9U9p5eDrmqfIIZwcmJvG6uu0mPjM+8cMC1KRWP8ZR8K8LVqaRxR+q
         /U5yBgpARe6r5wlqZmKNcrVtqWx+b4FVm3jNZ2bm0quqlZKtdBw27tJCJjF990LXw3b4
         YoZyK844w5/iiDse7D+BUq31ekpVviZj3wd7sXlZCVF9iSbRNQyNvE7zWDu7iJ4mKsNF
         26Gnr81qmObt9Ye2/gboYwk/oyFY+EG0WNY4XscnHfci3RX8gvfckSc1ovfWvV/pz33g
         xj48NdTi4qD5LPORAfgx8nKj0tpt1RlVe0iGyNWM0xnnRfyWTbfBBtjvLN67S1jo4sQj
         5mvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796772674; x=1797377474;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=6UqoEe6imcwrf8YhKuuFwk4+iZqjJRBAbO/RPqbiKFo=;
        b=D09TCCdRPI0uk/PhyhW4Pe0g+GrIDvZ1ETY73cAu19SISI6qMvXPVji5kmq3nNbBlI
         fyIQXMP6ShJhGbUk1k528i3KJN9ZW6LwWOIUsIj3wNJh231kD7enfPFyrGuvrLgI6V+L
         mK6JafH6iHDcAp91o3xKq3+LCBAB1dESTdbl9o/95sVXbyPNyB/XXYsOgyjORJTd1hz8
         VJol148g3nK36HIBmAJgguD0i4RFByEXbtbHWirTW3Z/Bytfly2DmeJ29U3CP+BQk552
         Vo8yya3xE/4nMGO7Ycz/jovqjzJA3HHgJLagMYG0PKtg56qJ1VtEQKRtTPj8n+/VRjAw
         AlQA==
X-Gm-Message-State: APuU4Z9Lv2B8KQgqxbVcjQVUaid3E+vuVV/BsLf7SoJYKkuBNOwBr3+L
	1pvVz6Cump+WFiRV7Vi1+39uqoW/MycrRGwfOssnN4rxswkO2ou/jpY130nf/w==
X-Gm-Gg: AZFdTZdaEEMCSYiAui2MoQIFj5XLZyjIaxJfRI/Wk3/wsgQEjorfn9fQRQM7BXGdUM5
	95GQ7NGhZds5yBr87LUIpb3jvtbjJQHcRWI1uv7I1JwBpOmRi73ujtHRTPo76FVevjJ3wambMA7
	mb2NZYClkJH5EZN1ziIUhjBW/2VHsjg9FyulFfiDbea8IVMdHXqSZRkYBZHZsCcU1gzWv2UZll2
	ygtmM52mhzck3c3+sDV2ks879ttk1Qaud8BVgJzv1pQfHSQEBhBhvBaiZLPTLmfgoawWyol8972
	I9DYQ2lYodZLBNe51FxvGyYyfpbNQUDS6OfllV30qf1T7/dkEAaQFST41NGRkl6mFwWOpgfSVYk
	T5qU0EhS6nM8/M8oNNhDd3YokrsMkFtA1ItNLqTkstE5EiuwEekn7hgTOPnI+/0E4UCsS3fHLpr
	zgENWmmVZA4B+TRLnIkWiKalNOg77cPwKBBnCL6OJMabfQ4u2kCcDX9OwNAGS2dcfr15fr9e0t9
	+9pQHK3X47IyK6T3784sQJIpwDjI5DekSPJeyBWfitH0+ggfKqgfv8CKy48pKuCXLVVMkwIFY9j
	+YingiNsOds59LKILQHXvGk=
X-Received: by 2002:a05:7022:283:10b0:187:c940:21b9 with SMTP id a92af1059eb24-1b5fe8b9a4amr528048c88.30.1796772673641;
        Tue, 08 Dec 2026 15:31:13 -0800 (PST)
Received: from unix.. ([181.229.23.179])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5fe66d5c8sm1898030c88.8.2026.12.08.15.31.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 15:31:13 -0800 (PST)
From: =?UTF-8?q?Iv=C3=A1n=20Ezequiel=20Rodriguez?= <ivanrwcm25@gmail.com>
To: linux-usb@vger.kernel.org
Cc: heikki.krogerus@linux.intel.com,
	gregkh@linuxfoundation.org,
	fanwu01@zju.edu.cn,
	huangwei@kylinos.cn,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v3 0/1] usb: typec: ucsi: acpi: fix use-after-free on remove
Date: Tue,  8 Dec 2026 20:31:08 -0300
Message-ID: <20261208233109.1134380-1-ivanrwcm25@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ucsi_acpi_remove() frees the UCSI instance before the ACPI notify
handler is gone, so a late notify uses freed memory. Removing the
handler first is not enough either: ucsi_unregister() waits for
command completions that only the handler signals.

Clear UCSI_ENABLE_NTFY_CONNECTOR_CHANGE before unregister.
ucsi_connector_change() then returns without touching the connector
array, and command completions still run. The handler is removed
after unregister, which flushes kacpi_notify_wq, and only then is
the instance destroyed. The mutex is not held across
ucsi_unregister(): that wait is fulfilled by the handler, so holding
the lock there deadlocks.

Changes in v3:
  - Drop the quiescing boolean. ucsi->ntfy is the gate.
  - Take the mutex with guard() / scoped_guard().
  - Cut the comments.

v2: <20260903232121.271776-1-ivanrwcm25@gmail.com>

Iván Ezequiel Rodriguez (1):
  usb: typec: ucsi: acpi: fix use-after-free on remove

 drivers/usb/typec/ucsi/ucsi_acpi.c | 21 +++++++++++++++++++--
 1 file changed, 19 insertions(+), 2 deletions(-)

-- 
2.43.0

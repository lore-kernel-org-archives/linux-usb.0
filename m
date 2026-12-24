Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798076838;
	b=UdEln2OkB6ZFbR/iGA/5g4+GhGC9cuasjKJJkbGcODX2H1h690S9bRTce3AmgvAH9E++
	 oenqV6XABMC08q4oksRcs7DiywBOGUBEHWigzwTHBD+hDnaASQSsdFTQIVu5RfSQSpcaf
	 4QCTFIbf9gpdpqNcmbJu8Vv+8EvmQv+f8e2s+kUqIZO9JX7aQKojeTpWu/b4/akYne86o
	 3t1xa8lMLcn9gL4gvaYKrQ7je5SBwU8EX6oDPnWFmvlDVAhiocyeEK3T6sdTrOZYqNqGi
	 utkgxQUzhS2IgoCuHre+2cg70idl3OK+Wam8O0upkK0B7jSKJKZtQNOl5lOqIFm6iMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798076838;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/vj+hqyRnEwNpylttVi2pdLGXAhoEAtm4+hypKdUeOI=;
	b=LFBjUjAI7fvzVdi5Odh+fwwJUgZwFKSjkeGR9wqApfXFDXvY7KXsppfJ2OCk4rNfRJjw
	 t5nnEzZN4yaEqA/TYn4RTrW+cCz8/tAImn4UohenYPngDR1EKaNi7L925elasiaS1yD5w
	 5xrT4P8uRcTx7VC/+8vPUDrXh98v6Ms5J/WDg337MlxdPLKXyFSOQxjmsP5qcmKK1ljdJ
	 QneNyx1NhtfFt3zR2TUxDXENgv2uPe8MVnG/OLE/4r6cxD7KF6KAXALpBszqe4N2+6WDS
	 6PLP6uWkGKv7LsvdGNiwVvIU2OSA85uuiPxLQXlOlzGZhWj4cKe9neTxxw1ytBBJE0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kalf2WyG;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92556606A31F
	for <linux-usb@vger.kernel.org>; Thu, 24 Dec 2026 01:47:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92556606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kalf2WyG
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-491f34b4e0fso1141903f8f.2
        for <linux-usb@vger.kernel.org>; Wed, 23 Dec 2026 17:47:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798076837; x=1798681637; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/vj+hqyRnEwNpylttVi2pdLGXAhoEAtm4+hypKdUeOI=;
        b=kalf2WyGZ/AhC62HUbC0qt2rSkNFqgv81Za6ZxgtxoxAEvff+zog2C7IPk4pMV6b7q
         vo+0RTb6Xv/WYa/r4nG8mgVShi2wFfPjtenqlCmPs27HgEoYRqTYn4QG3VaOHwRtWbot
         /Bp7gPJzWHmcp45cUYKX2KgGg31+SVqquykcVnssjEEqAhDKYraeF86n1soVWcJnxTYm
         6AYVuzty/A0R6szkXLIbHGy507Tw5wufxYueoA+ubrnsPBFYFzhPYeMHq2T5q3if1+/D
         JDV7TTYpgd5QLab6rFG9PRFsB6X3gaxr4ZUoDC4I+agRbgrc1kcaunehd97cl2VX3MNa
         u9+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798076837; x=1798681637;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/vj+hqyRnEwNpylttVi2pdLGXAhoEAtm4+hypKdUeOI=;
        b=uF/Pe6ZNY1J56BV/rN2GkU08sVN8CmjKQA6EhbYEN6vbxgDPXEz4Mj0uBWf9+00Znz
         HQ8paSQTVt0tHhZLeQeFnRsTK2gZ2cEw+uHmW3YhStPAhkrWYsR9dxmnVthjWz08Il+h
         i02VmHrOPDTcsnwFpnZ/m6P2LZI5OyTHZVMWIe1uZTIyrybEFtuEvXYjXc0hFhpviFm1
         BVsaYfDkMxSR832FAKpGD5e4OMM+C1IKSyvhYt+iKTrjZPk8mdc9NiL/9iJdolT5uDOt
         HV0iwkxQGbZhKLF83swP3ehAN/t/PNuKaeNdDXsKT2wSdSbXByc8oRnGdvy6chRJBW6N
         bAtQ==
X-Forwarded-Encrypted: i=1; AL+hErGk+zbokOYeo7Qh0HnCJqNCE490SaOFdCHePvtCN/BWIZ9dErD0tH43GAHQjI4XtUmWDiATRvY2CEg=@vger.kernel.org
X-Gm-Message-State: AB4q+uEGjYdPWLPJGBQdQgrfa+NNmDy0/wHh4tIop7bKVseGYqPGVvrH
	lVySafDwQQxvTeWD+iT3H4wlc0gvUu2ShMboWGjYEwhYVgiXLHwChDwf
X-Gm-Gg: AZFdTZeZ7HdXZH2rsCd8SYB50pfIWSqsjnSQnZ+C0AJ7V3In+1GKvGKSnKdF96zJHOs
	pdVYgKPDgWuXUMG9b8WFll66g3hqv8GRJhWXtNvHRMl0FUsuSbEsGe4JVZX1tQ9OgFn4qn7NV59
	HhjSLU+e7WYfZw9XKw6W9YxJvYcQyCNmEtUY2gpbVSftfXS0/cnTEHEkS6feGDp/C+V4rPIiEXi
	47fGozKC6UaTja9/KkkueyZVf9II9zIbYPgmz1ahm7rJgXioHQROwTx5vo0WaDCeX0IqQagTeC7
	yxmHUSqRnWi6tj0o26swlCHuBffJPB4gMUfjAZLQUAbQxl21S07i4qccrxbbFXYeHFf9pmLdCTo
	8TOsM4+q2H4+9J7kz9dATN4i1AXsi4AqYHFkDaGmbhtEMa+gbb0pon95ivsx//xiukXYrWSC6EH
	2h34qg17Gx2UFEumP8VdolMIXie4m6UJNJDDsV0B2nTrcj9l6M4y8+B0PbO5JJUxF5bnr81CptO
	BPCq8yPBbpbEpayZkB7zrIoIRuQkfH6/EKOMILqjgn/jwh4eEVwxiIeyPZAbXI0Cqy6dJHw+fID
	7ds7ZIFDLhq1XCtbrMMcMFB4P0s9NM6lN0BQq7DrZXztlZsR1/2QYtLULznk0Iqpm0+KEjoOl60
	u/2K0LpcOABu/bGH8tPc=
X-Received: by 2002:a05:6000:1889:b0:4ef:b21f:b240 with SMTP id ffacd0b85a97d-4effe7bd1fbmr12101936f8f.40.1798076836885;
        Wed, 23 Dec 2026 17:47:16 -0800 (PST)
Received: from andrewsalko.domain.foss.kharkov.ua ([188.190.249.216])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f14e68a588sm2852527f8f.5.2026.12.23.17.47.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 17:47:16 -0800 (PST)
From: Vladyslav Tymoshchuk <tvlad744@gmail.com>
To: Andrei Kuchynski <akuchynski@chromium.org>
Cc: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Sebastian Reichel <sre@kernel.org>,
	Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Abel Vesa <abel.vesa@oss.qualcomm.com>,
	Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>,
	Joonhoe Kim <26rote@gmail.com>,
	Zhendong Liu <yzddmr6@gmail.com>,
	Jameson Thies <jthies@google.com>,
	Ivan Ezequiel Rodriguez <ivanrwcm25@gmail.com>,
	linux-arm-msm@vger.kernel.org,
	linux-pm@vger.kernel.org,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 1/7] usb: typec: ucsi: Clear the connector state on unregister
Date: Thu, 24 Dec 2026 03:47:06 +0200
Message-ID: <20261224014707.14265-1-tvlad744@gmail.com>
X-Mailer: git-send-email 2.45.1.windows.1
In-Reply-To: <20261223140047.1414687-1-akuchynski@chromium.org>
References: <20261211161608.1773-2-tvlad744@gmail.com> <20261223140047.1414687-1-akuchynski@chromium.org>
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

Hi Andrei,

Thanks for the review. I sent v4 [1] shortly before your mail, so this
refers to its code.

Canceling con->work in ucsi_unregister_port() is cleaner than doing it
in both callers; I will do that in v5.

I would like to keep the rest of the locking as in v4, for these reasons:

- ucsi_ccg_sync_control() indexes ucsi->connector for SET_NEW_CAM, which
  can run until the ports and altmodes are unregistered. So
  ucsi->connector has to stay valid until the port loop finishes. v4
  still clears it too early in the error path of ucsi_init(), I will fix
  that in v5.

- Because ucsi->connector is still non-NULL during that loop, v4 checks
  ucsi->ntfy under ntfy_lock in ucsi_resume(). Otherwise a concurrent
  ucsi_resume() (for example from cros_ucsi_write_timeout() or
  cros_ucsi_event() on PD_EVENT_INIT) can queue resume_work again after
  ucsi_unregister() cancels it, and ucsi_resume_work() then walks
  ucsi->connector while it is being freed.

- Since ucsi_resume() checks ucsi->ntfy and ucsi_resume_work() walks
  ucsi->connector, ucsi->connector has to be published before ucsi->ntfy
  in ucsi_init(); otherwise a concurrent ucsi_resume() in between could
  dereference NULL.

- With ucsi->ntfy cleared under ntfy_lock, no new connector work can be
  queued, so cancel_work_sync() in ucsi_unregister_port() is enough.
  disable_work_sync() was added in v6.10 and the patch is tagged for
  stable.

- EVENT_PENDING still has to be cleared after canceling con->work,
  otherwise all later connector changes are dropped after re-registration.

Does that look reasonable to you?

[1] https://lore.kernel.org/all/a4d060a57849c9830981217edbd5e6ec203a349e.1798025833.git.tvlad744@gmail.com/

Thanks,
Vladyslav

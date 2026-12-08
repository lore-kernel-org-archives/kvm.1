Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796735596;
	b=Hp8D0f+pX9eeAVmwompLGWeOac+Mq1uy9Iw0oKT1quLFtslaGhwP3OX+j/helWQpEl2J
	 D433y/+7SjbN58MJHLEMDecNF3s94T9U4NROeOhAV15elAO3LjEbVtzBoP/BzaeLkld9w
	 sXMuZXhYRe+OXTajibMbo31flQqny01VWkSBUf8EG9tOiXk2zgGOZ8daY7otgiG3mrqNo
	 TOcogoncCK0sH+zeqCRKfpXqlxWHRII4hflVsA/ddm2ebKUSxTBKZazHA6zmWddrJu0MF
	 4D+xZElrhqINfMvU7YaZeYC88yRegT4qGCFYyLf1f345X+wAp2UThbGSzDDvR131sQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796735596;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=7KAVaa1sLD2v1vX47yQxS6DmSMBhZ+i+yeRzKrz1fhM=;
	b=tLWuR0SGJuSOpiMNHYO0aQtVZA4iLV5XY6AEglrm8s9RMQlfXZoS+KhLC1Rax1p/rh3c
	 kHfpIbILQSxzdksKyVBt8pO13D2Le9cFWlvxapMmC1f/NhIVTgCTHgQfV16gIPnV9vsal
	 qJ939GJ1WP5uzNyRAQ/0LapFG3UNoeM1rY3zhDiGvw4EkMo5jLwYzfxT6XmNiylqBDPio
	 5L6Mt123H7lc9FvOpx9p4wghkyrmmoa1AbX1eyY9NnTFk6cA0CkHpqW2aop6C4xLL8J68
	 T3f6Inyk8cNkGpkSnW/Y1lvdgDQZck3rKkx89f+gUJQR5GjKlXJc7mkMxnZu3CMZ95g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=resnulli.us;
	spf=pass smtp.mailfrom=resnulli.us;
	dkim=pass header.d=resnulli.us header.i=@resnulli.us header.a=rsa-sha256 header.s=google header.b="ki9EJrr/";
	arc=none smtp.remote-ip=209.85.167.50
Received: from mail-lf1-f50.google.com (mail-lf1-f50.google.com [209.85.167.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A563606A31D
	for <kvm@vger.kernel.org>; Tue,  8 Dec 2026 13:13:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A563606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=resnulli.us
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=resnulli.us
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=resnulli.us header.i=@resnulli.us header.a=rsa-sha256 header.s=google header.b=ki9EJrr/
Received: by mail-lf1-f50.google.com with SMTP id 2adb3069b0e04-5c39bb7bfc0so1569637e87.3
        for <kvm@vger.kernel.org>; Tue, 08 Dec 2026 05:13:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=resnulli.us; s=google; t=1796735589; x=1797340389; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7KAVaa1sLD2v1vX47yQxS6DmSMBhZ+i+yeRzKrz1fhM=;
        b=ki9EJrr/TzV3JTbbS+QQELYYTCjcIwiYeQuucdd5tIvzF8GPY5SnpqpqpDy1PY0KeU
         Ks6D+jwk+a9WLytlnJQMEUBhyDLHLzsJrK4hcOnRFrabO8KkH/s+GiAwcQVXE6nrqe6w
         qe++CCW86/XuFS76k+E9hq2tP+Pj+II0aq5KFVnsmGzaqpQb582WlUs57G7RwMsk4eTt
         s0NbkiWxZWDZPEDBgCKN+aEWw/34ubzPF8roZI+33oaAiZgQrRnynQCEVviQKKyiM/U2
         V7d/uJsCLp7qWtSagcm5QSeXl9Bbil+VX4p6QMJ0pIwIYEWNvf/292JUTy/mTZhF6NKJ
         YWTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796735589; x=1797340389;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7KAVaa1sLD2v1vX47yQxS6DmSMBhZ+i+yeRzKrz1fhM=;
        b=gxqOGCo8PXFKTq3frKzGgkpeX2VYXd9wCXsNDxuBcamQBPA84vb5IyfreR+bLeAZT9
         Khml61NCs2Qi6tqIFTkSZFlfr2iaIBANxgDEz3voTshTMLWP8ZQJ5aMULCobIdjFdG+P
         7yeZw3xhwG9UUJBL+VE1N7z2DIpJfrxPl26LhUva3Im0k7qKkCQ8VXscJDvfQniKCGXy
         zjMRMFSRR+Bqdc9Ftqv79anCgupj16WGj5vS+cFgizx+4IqQPWMqFkpMylTaf23/xh+B
         7bqwxVwooUQcXvIZIm9dGtaM7F1AJ5uiFPgns7kgaSBLk6U/bQzKQMP0Jyk3UNObNftz
         mRgQ==
X-Forwarded-Encrypted: i=1; AL+hErEBF0VuU7Xk3qrbJBYMwtOvFYbW4zKw403PhN9bJrrdK9m9dlFtcuIy6e/vFsE0N/opjIk=@vger.kernel.org
X-Gm-Message-State: AB4q+uFZs5MRS5Iq6skoz1ajFqTyoqp9r3a0MT0Br5jENiTrG8l74UBk
	F+YT8ctMdAdO4Js6GMg2Syh81JEyexDxsUAqzbWPZjgQGUTLjtNsCyVScnsAw5PAvwI=
X-Gm-Gg: AZFdTZeSHUdZ71P2VJS8RBo2X8hMlMFOEpu5SS5AaHm/TBNcAJosLLq56TMqomoujNP
	c96PRDs0jSK6uwwc/O9HrjS8uOaS6Hf5+yjS/so10vJzpTWcUGJ8h5djVlSjjFSia11AcB79lGQ
	o9DOMlgmr2qrl78CdCxza2AzYYGu7311x4hngrj7LGLwrJuE1EU7dwwczaseFfaSQqlEUbnJWXf
	FKFVLWzD1bTFy3wYWE5ch78qoiH8QCtkJ1U8AjeJMfGkbmY1Ms9DHFupnAOVXAFmVSjxQpwCXNf
	NAEHb+xj+NgxOIsUgP37s3hHDqt1iyvN8BBJrUFxieCjibCi7fkrUwr+l56wY6GMeesfRogUZFz
	nlJD+w7xLeK9NAzPZrqfZTouk/NOD7XUN+m/6H0UQuaePKs2PsiaUTo8VTd/MUOYlcT4eswEfDV
	qV5rllHf0MucD9OYzFWtUfLjMRkTAWST7piHTWJOYdIqVrf0rPNjqtG685DcxzDGnIhiw+0tEha
	SihuBmtUPOhEYMfSO4Tkld4Z1BWexGCwODoOG7FV2Ouo7KWLh/LJ3ICd6XcMBeMGRUKBo3Xupvx
	KvByZvStTxD/KMKutXGBiD9DTGSWu8WTDbizXXo=
X-Received: by 2002:a05:6512:3a86:b0:5c3:a845:c32c with SMTP id 2adb3069b0e04-5c3a845c502mr710922e87.65.1796735589043;
        Tue, 08 Dec 2026 05:13:09 -0800 (PST)
Received: from localhost ([140.209.217.211])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c38fa28752sm2573430e87.76.2026.12.08.05.13.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 05:13:08 -0800 (PST)
Date: Tue, 8 Dec 2026 14:13:03 +0100
From: Jiri Pirko <jiri@resnulli.us>
To: Jason Gunthorpe <jgg@ziepe.ca>
Cc: Jarkko Sakkinen <jarkko@kernel.org>, linux-coco@lists.linux.dev, 
	linux-kernel@vger.kernel.org, linux-api@vger.kernel.org, x86@kernel.org, kvm@vger.kernel.org, 
	linux-doc@vger.kernel.org, david.quigley@intel.com, lukas@wunner.de, ksinyuk@kernel.org, 
	rodrigo.vivi@intel.com, cedric.xing@intel.com, sameo@meta.com, drdeeglaze@gmail.com, 
	James.Bottomley@hansenpartnership.com, aik@amd.com, jpiotrowski@nvidia.com, qinkun@google.com, 
	pgonda@google.com, jic23@kernel.org, alistair.francis@wdc.com, ankita@nvidia.com, 
	suzuki.poulose@arm.com, kas@kernel.org, rick.p.edgecombe@intel.com, 
	elena.reshetova@intel.com, dave.hansen@linux.intel.com, 
	sathyanarayanan.kuppuswamy@linux.intel.com, peter.fang@intel.com, zohar@linux.ibm.com, yeoreum.yun@arm.com, 
	aneesh.kumar@kernel.org, dave.jiang@intel.com, nik.borisov@suse.com, 
	sergii.dmytruk@3mdeb.com
Subject: Re: [PATCH RFC v2 0/9] attestation: Add a common subsystem and TDX
 support
Message-ID: <axfclvint6AYbKTb@FV6GYCPJ69>
References: <20261113160838.2512652-1-jiri@resnulli.us>
 <axXPfQwlEwKsXy0-@kernel.org>
 <axbYYhbOjmKKK_Ey@FV6GYCPJ69>
 <20261207161507.GP1074888@ziepe.ca>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261207161507.GP1074888@ziepe.ca>

Mon, Dec 07, 2026 at 05:15:07PM +0100, jgg@ziepe.ca wrote:
>On Mon, Dec 07, 2026 at 05:02:30PM +0100, Jiri Pirko wrote:
>> Sun, Dec 06, 2026 at 10:11:25PM +0100, jarkko@kernel.org wrote:
>> >On Fri, Nov 13, 2026 at 05:08:29PM +0100, Jiri Pirko wrote:
>> >> From: Jiri Pirko <jiri@nvidia.com>
>> 
>> [..]
>> 
>> >- event-log: firmware TCG2 log (base spec should use a generic TCG2
>> >  name rather than 'ccel').
>> 
>> I renamed "ccel" format to "tcg-event-log"
>
>I'm not sure this is fully best, tcg-event-log is a data format
>
>but ccel/acpi/dtrm are who created the log, and userspace does need to
>know that, I think.
>
>Maybe tcg-event-logs is a new class and the format is the ccel ?

Does not sound good to me to have it as class. It is a format of data.
CCEL/DTRM/etc is then kind of a "profile". Describes what is encoded
within. I did asked Claude to do a little reasearch in this area, this
is the result:

+---------------------+------------------------+-------------------+-----------+
| Device              | Object                 | Format            | Profile   |
+=====================+========================+===================+===========+
| TDX guest           | firmware log, found    | tcg-event-log     | uefi-cc   |
|                     | through ACPI CCEL      |                   |           |
+---------------------+------------------------+-------------------+-----------+
| Arm CCA realm       | firmware log, found    | tcg-event-log     | uefi-cc   |
|                     | through ACPI CCEL      |                   |           |
+---------------------+------------------------+-------------------+-----------+
| TPM 2.0, UEFI       | firmware log, from     | tcg-event-log     | pc-client |
| machine             | ACPI TPM2 or EFI       |                   |           |
+---------------------+------------------------+-------------------+-----------+
| TPM 2.0, Power      | firmware log, from     | tcg-event-log     | pc-client |
| guest               | linux,sml-log          |                   |           |
+---------------------+------------------------+-------------------+-----------+
| SVSM vTPM, SEV-SNP  | firmware log           | tcg-event-log     | pc-client |
| guest               |                        |                   |           |
+---------------------+------------------------+-------------------+-----------+
| TPM 1.2             | firmware log, SHA-1    | tcg-event-log-1.2 | pc-client |
|                     | only                   |                   |           |
+---------------------+------------------------+-------------------+-----------+
| TPM 2.0, after an   | DRTM log, from the TXT | tcg-event-log     | intel-txt |
| Intel TXT launch    | heap                   |                   |           |
+---------------------+------------------------+-------------------+-----------+
| TPM 2.0, after an   | DRTM log               | tcg-event-log     | arm-drtm  |
| Arm dynamic launch  |                        |                   |           |
+---------------------+------------------------+-------------------+-----------+
| TPM 2.0, TCG D-RTM  | DRTM log, from the     | tcg-event-log     | tcg-drtm  |
| platform            | ACPI DRTM table        |                   |           |
+---------------------+------------------------+-------------------+-----------+

In future, there may be more formats to come, like tcg-cel-tlv,
tcg-cel-json and others.

Note that one profile may be allicable to multiple formats.

Makes some sense?

<?php

namespace App\Exports;

use Maatwebsite\Excel\Concerns\FromArray;
use Maatwebsite\Excel\Concerns\WithHeadings;
use Maatwebsite\Excel\Concerns\WithStyles;
use Maatwebsite\Excel\Concerns\WithColumnWidths;
use Maatwebsite\Excel\Concerns\WithEvents;
use PhpOffice\PhpSpreadsheet\Worksheet\Worksheet;
use PhpOffice\PhpSpreadsheet\Style\Border;
use Maatwebsite\Excel\Events\AfterSheet;

class MonthlyRecapExport implements FromArray, WithHeadings, WithStyles, WithColumnWidths, WithEvents
{
    protected $recapData;
    protected $daysInMonth;
    protected $monthName;

    public function __construct(array $recapData, int $daysInMonth, string $monthName)
    {
        $this->recapData   = $recapData;
        $this->daysInMonth = $daysInMonth;
        $this->monthName   = $monthName;
    }

    public function array(): array
    {
        $exportArray = [];

        foreach ($this->recapData as $data) {
            $row     = ['Nama Siswa' => $data['name']];
            $summary = ['Hadir' => 0, 'Terlambat' => 0, 'Sakit' => 0, 'Izin' => 0, 'Alpha' => 0];

            for ($day = 1; $day <= $this->daysInMonth; $day++) {
                $status = $data['status_by_day'][$day] ?? 'Alpha';

                if ($status === 'Pulang') {
                    $reportStatus = 'Hadir';
                } elseif ($status === 'N/A') {
                    $reportStatus = '-';
                } else {
                    $reportStatus = $status;
                }

                $row[$day] = $reportStatus;

                if (isset($summary[$reportStatus])) {
                    $summary[$reportStatus]++;
                }
            }

            $row['Hadir']     = $summary['Hadir'];
            $row['Terlambat'] = $summary['Terlambat'];
            $row['Sakit']     = $summary['Sakit'];
            $row['Izin']      = $summary['Izin'];
            $row['Alpha']     = $summary['Alpha'];

            $exportArray[] = $row;
        }

        return $exportArray;
    }

    public function headings(): array
    {
        $headings = ['Nama Siswa'];

        for ($i = 1; $i <= $this->daysInMonth; $i++) {
            $headings[] = $i;
        }

        $headings[] = 'Hadir';
        $headings[] = 'Terlambat';
        $headings[] = 'Sakit';
        $headings[] = 'Izin';
        $headings[] = 'Alpha';

        return $headings;
    }

    public function columnWidths(): array
    {
        $widths = ['A' => 28];

        for ($i = 0; $i < $this->daysInMonth; $i++) {
            $col          = \PhpOffice\PhpSpreadsheet\Cell\Coordinate::stringFromColumnIndex($i + 2);
            $widths[$col] = 8;
        }

        $summaryStart = $this->daysInMonth + 2;
        foreach (['Hadir', 'Terlambat', 'Sakit', 'Izin', 'Alpha'] as $idx => $label) {
            $col          = \PhpOffice\PhpSpreadsheet\Cell\Coordinate::stringFromColumnIndex($summaryStart + $idx);
            $widths[$col] = $label === 'Terlambat' ? 13 : 10;
        }

        return $widths;
    }

    public function styles(Worksheet $sheet): array
    {
        return [];
    }

    public function registerEvents(): array
    {
        return [
            AfterSheet::class => function (AfterSheet $event) {
                $sheet     = $event->sheet->getDelegate();
                $totalCols = 1 + $this->daysInMonth + 5;
                $lastCol   = \PhpOffice\PhpSpreadsheet\Cell\Coordinate::stringFromColumnIndex($totalCols);

                $sheet->insertNewRowBefore(1, 2);

                $sheet->setCellValue('A1', 'Rekap Absensi Bulanan - ' . $this->monthName);
                $sheet->setCellValue('A2', 'Dicetak pada: ' . now()->format('d/m/Y H:i'));
                $sheet->mergeCells('A1:' . $lastCol . '1');
                $sheet->mergeCells('A2:' . $lastCol . '2');

                $sheet->getStyle('A1')->getFont()->setBold(true)->setSize(13);
                $sheet->getStyle('A1:A2')->getAlignment()->setHorizontal('center');

                $lastRow = count($this->recapData) + 3;

                $sheet->getStyle('A3:' . $lastCol . '3')->applyFromArray([
                    'font'      => ['bold' => true, 'color' => ['argb' => 'FFFFFFFF']],
                    'fill'      => ['fillType' => 'solid', 'startColor' => ['argb' => 'FF1E40AF']],
                    'alignment' => ['horizontal' => 'center'],
                ]);

                $dataColStart = \PhpOffice\PhpSpreadsheet\Cell\Coordinate::stringFromColumnIndex(2);
                $sheet->getStyle($dataColStart . '4:' . $lastCol . $lastRow)
                    ->getAlignment()->setHorizontal('center');

                $sheet->getStyle('A3:' . $lastCol . $lastRow)
                    ->getBorders()->getAllBorders()
                    ->setBorderStyle(Border::BORDER_THIN);
            },
        ];
    }
}